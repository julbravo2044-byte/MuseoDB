from fastapi import FastAPI, HTTPException, Query
from psycopg import connect, sql, IntegrityError, DataError
from psycopg.rows import dict_row
app=FastAPI(title="MuseoDB",version="1.0")
TABLES={'department': {'pk': ['id'], 'fields': ['id', 'name']}, 'classification': {'pk': ['id'], 'fields': ['id', 'name']}, 'culture': {'pk': ['id'], 'fields': ['id', 'name']}, 'repository': {'pk': ['id'], 'fields': ['id', 'name']}, 'object_name': {'pk': ['id'], 'fields': ['id', 'name']}, 'artwork': {'pk': ['object_id'], 'fields': ['object_id', 'object_number', 'is_highlight', 'is_timeline_work', 'is_public_domain', 'gallery_number', 'accession_year', 'title', 'period', 'dynasty', 'reign', 'portfolio', 'constituent_id', 'object_date', 'object_begin_date', 'object_end_date', 'medium', 'dimensions', 'credit_line', 'rights_and_reproduction', 'link_resource', 'object_wikidata_url', 'metadata_date', 'department_id', 'classification_id', 'culture_id', 'repository_id', 'object_name_id']}, 'artist_credit': {'pk': ['id'], 'fields': ['id', 'artist_role', 'artist_prefix', 'artist_display_name', 'artist_display_bio', 'artist_suffix', 'artist_alpha_sort', 'artist_nationality', 'artist_begin_date', 'artist_end_date', 'artist_gender', 'artist_ulan_url', 'artist_wikidata_url']}, 'artwork_artist_credit': {'pk': ['object_id', 'position'], 'fields': ['object_id', 'position', 'value_id']}, 'geography': {'pk': ['id'], 'fields': ['id', 'geography_type', 'city', 'state', 'county', 'country', 'region', 'subregion', 'locale', 'locus', 'excavation', 'river']}, 'artwork_geography': {'pk': ['object_id', 'position'], 'fields': ['object_id', 'position', 'value_id']}, 'tag': {'pk': ['id'], 'fields': ['id', 'tags', 'tags_aat_url', 'tags_wikidata_url']}, 'artwork_tag': {'pk': ['object_id', 'position'], 'fields': ['object_id', 'position', 'value_id']}}
def spec(table):
    if table not in TABLES: raise HTTPException(404,"Tabla desconocida")
    return TABLES[table]
def ident(table): return sql.Identifier("museum",table)
def execute(q,args=(),one=False):
    try:
        with connect(row_factory=dict_row) as conn:
            with conn.cursor() as cur:
                cur.execute(q,args)
                return cur.fetchone() if one else cur.fetchall()
    except IntegrityError as e: raise HTTPException(409,"Restricción de integridad") from e
    except DataError as e: raise HTTPException(422,"Valor inválido") from e
@app.get("/health")
def health(): return execute("SELECT 1 AS ok",one=True)
@app.get("/tables")
def tables(): return TABLES
@app.get("/tables/{table}")
def listing(table:str,limit:int=Query(50,ge=1,le=500),offset:int=Query(0,ge=0)):
    s=spec(table); return execute(sql.SQL("SELECT * FROM {} ORDER BY {} LIMIT %s OFFSET %s").format(ident(table),sql.SQL(",").join(map(sql.Identifier,s['pk']))),(limit,offset))
def predicate(table,key):
    keys=spec(table)['pk']; vals=key.split(',')
    if len(vals)!=len(keys): raise HTTPException(422,"Clave inválida")
    try: vals=[int(v) for v in vals]
    except ValueError: raise HTTPException(422,"Clave inválida")
    return sql.SQL(" AND ").join(sql.SQL("{}=%s").format(sql.Identifier(k)) for k in keys),vals
@app.get("/tables/{table}/{key}")
def get(table:str,key:str):
    w,v=predicate(table,key); r=execute(sql.SQL("SELECT * FROM {} WHERE {}").format(ident(table),w),v,True)
    if r is None: raise HTTPException(404,"Registro inexistente")
    return r
def validate(table,body,update=False):
    s=spec(table); allowed=set(s['fields'])- (set(s['pk']) if update else set())
    if not body or not set(body)<=allowed or any(isinstance(v,(dict,list)) for v in body.values()): raise HTTPException(422,"Campos inválidos")
@app.post("/tables/{table}",status_code=201)
def create(table:str,body:dict):
    validate(table,body); return execute(sql.SQL("INSERT INTO {} ({}) VALUES ({}) RETURNING *").format(ident(table),sql.SQL(",").join(map(sql.Identifier,body)),sql.SQL(",").join(sql.Placeholder() for _ in body)),list(body.values()),True)
@app.patch("/tables/{table}/{key}")
def update(table:str,key:str,body:dict):
    validate(table,body,True); w,v=predicate(table,key); r=execute(sql.SQL("UPDATE {} SET {} WHERE {} RETURNING *").format(ident(table),sql.SQL(",").join(sql.SQL("{}=%s").format(sql.Identifier(k)) for k in body),w),list(body.values())+v,True)
    if r is None: raise HTTPException(404,"Registro inexistente")
    return r
@app.delete("/tables/{table}/{key}")
def delete(table:str,key:str):
    w,v=predicate(table,key); r=execute(sql.SQL("DELETE FROM {} WHERE {} RETURNING *").format(ident(table),w),v,True)
    if r is None: raise HTTPException(404,"Registro inexistente")
    return r
