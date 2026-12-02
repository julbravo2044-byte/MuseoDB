-- Auditoría adicional de solo lectura; ejecutar después de 07.
SELECT count(*) AS ids_no_conservados FROM (SELECT object_id::bigint FROM staging.clean EXCEPT SELECT object_id FROM museum.artwork) q;
SELECT count(*) AS urls_distintas FROM staging.clean s JOIN museum.artwork a ON a.object_id=s.object_id::bigint WHERE s.link_resource IS DISTINCT FROM a.link_resource;
SELECT count(*) AS fechas_invertidas FROM museum.artwork WHERE CASE WHEN object_begin_date ~ '^-?[0-9]{1,9}$' AND object_end_date ~ '^-?[0-9]{1,9}$' THEN object_begin_date::int > object_end_date::int ELSE false END;
SELECT count(*) AS indicadores_invalidos FROM museum.artwork WHERE lower(is_public_domain) NOT IN ('true','false');
-- Proyección tipada de consulta, sin modificar tablas.
SELECT object_id, CASE WHEN accession_year ~ '^[0-9]{4}$' THEN accession_year::int END AS accession_year_int, CASE lower(is_public_domain) WHEN 'true' THEN true WHEN 'false' THEN false END AS public_domain_bool FROM museum.artwork ORDER BY object_id LIMIT 10;
