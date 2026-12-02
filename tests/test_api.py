import os,uuid,httpx
BASE=os.getenv("API_URL","http://localhost:8000")
def test_crud():
    with httpx.Client(base_url=BASE) as c:
        assert c.get('/health').status_code==200
        name='test-'+uuid.uuid4().hex
        r=c.post('/tables/department',json={'name':name}); assert r.status_code==201
        k=r.json()['id']; path=f'/tables/department/{k}'
        try:
            assert c.get(path).json()['name']==name
            assert c.patch(path,json={'name':name+'-updated'}).status_code==200
            assert c.post('/tables/department',json={'name':name+'-updated'}).status_code==409
        finally: assert c.delete(path).status_code==200
        assert c.get(path).status_code==404
        assert c.get('/tables/invalid').status_code==404
