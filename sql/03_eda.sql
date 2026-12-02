SET datestyle = 'ISO, MDY';
SELECT count(*) AS registros, count(DISTINCT object_id) AS ids FROM staging.clean;
SELECT 'object_number' AS atributo, count(*) FILTER (WHERE object_number IS NULL) AS nulos, count(DISTINCT object_number) AS distintos FROM staging.clean
UNION ALL
SELECT 'is_highlight' AS atributo, count(*) FILTER (WHERE is_highlight IS NULL) AS nulos, count(DISTINCT is_highlight) AS distintos FROM staging.clean
UNION ALL
SELECT 'is_timeline_work' AS atributo, count(*) FILTER (WHERE is_timeline_work IS NULL) AS nulos, count(DISTINCT is_timeline_work) AS distintos FROM staging.clean
UNION ALL
SELECT 'is_public_domain' AS atributo, count(*) FILTER (WHERE is_public_domain IS NULL) AS nulos, count(DISTINCT is_public_domain) AS distintos FROM staging.clean
UNION ALL
SELECT 'object_id' AS atributo, count(*) FILTER (WHERE object_id IS NULL) AS nulos, count(DISTINCT object_id) AS distintos FROM staging.clean
UNION ALL
SELECT 'gallery_number' AS atributo, count(*) FILTER (WHERE gallery_number IS NULL) AS nulos, count(DISTINCT gallery_number) AS distintos FROM staging.clean
UNION ALL
SELECT 'department' AS atributo, count(*) FILTER (WHERE department IS NULL) AS nulos, count(DISTINCT department) AS distintos FROM staging.clean
UNION ALL
SELECT 'accession_year' AS atributo, count(*) FILTER (WHERE accession_year IS NULL) AS nulos, count(DISTINCT accession_year) AS distintos FROM staging.clean
UNION ALL
SELECT 'object_name' AS atributo, count(*) FILTER (WHERE object_name IS NULL) AS nulos, count(DISTINCT object_name) AS distintos FROM staging.clean
UNION ALL
SELECT 'title' AS atributo, count(*) FILTER (WHERE title IS NULL) AS nulos, count(DISTINCT title) AS distintos FROM staging.clean
UNION ALL
SELECT 'culture' AS atributo, count(*) FILTER (WHERE culture IS NULL) AS nulos, count(DISTINCT culture) AS distintos FROM staging.clean
UNION ALL
SELECT 'period' AS atributo, count(*) FILTER (WHERE period IS NULL) AS nulos, count(DISTINCT period) AS distintos FROM staging.clean
UNION ALL
SELECT 'dynasty' AS atributo, count(*) FILTER (WHERE dynasty IS NULL) AS nulos, count(DISTINCT dynasty) AS distintos FROM staging.clean
UNION ALL
SELECT 'reign' AS atributo, count(*) FILTER (WHERE reign IS NULL) AS nulos, count(DISTINCT reign) AS distintos FROM staging.clean
UNION ALL
SELECT 'portfolio' AS atributo, count(*) FILTER (WHERE portfolio IS NULL) AS nulos, count(DISTINCT portfolio) AS distintos FROM staging.clean
UNION ALL
SELECT 'constituent_id' AS atributo, count(*) FILTER (WHERE constituent_id IS NULL) AS nulos, count(DISTINCT constituent_id) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_role' AS atributo, count(*) FILTER (WHERE artist_role IS NULL) AS nulos, count(DISTINCT artist_role) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_prefix' AS atributo, count(*) FILTER (WHERE artist_prefix IS NULL) AS nulos, count(DISTINCT artist_prefix) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_display_name' AS atributo, count(*) FILTER (WHERE artist_display_name IS NULL) AS nulos, count(DISTINCT artist_display_name) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_display_bio' AS atributo, count(*) FILTER (WHERE artist_display_bio IS NULL) AS nulos, count(DISTINCT artist_display_bio) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_suffix' AS atributo, count(*) FILTER (WHERE artist_suffix IS NULL) AS nulos, count(DISTINCT artist_suffix) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_alpha_sort' AS atributo, count(*) FILTER (WHERE artist_alpha_sort IS NULL) AS nulos, count(DISTINCT artist_alpha_sort) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_nationality' AS atributo, count(*) FILTER (WHERE artist_nationality IS NULL) AS nulos, count(DISTINCT artist_nationality) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_begin_date' AS atributo, count(*) FILTER (WHERE artist_begin_date IS NULL) AS nulos, count(DISTINCT artist_begin_date) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_end_date' AS atributo, count(*) FILTER (WHERE artist_end_date IS NULL) AS nulos, count(DISTINCT artist_end_date) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_gender' AS atributo, count(*) FILTER (WHERE artist_gender IS NULL) AS nulos, count(DISTINCT artist_gender) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_ulan_url' AS atributo, count(*) FILTER (WHERE artist_ulan_url IS NULL) AS nulos, count(DISTINCT artist_ulan_url) AS distintos FROM staging.clean
UNION ALL
SELECT 'artist_wikidata_url' AS atributo, count(*) FILTER (WHERE artist_wikidata_url IS NULL) AS nulos, count(DISTINCT artist_wikidata_url) AS distintos FROM staging.clean
UNION ALL
SELECT 'object_date' AS atributo, count(*) FILTER (WHERE object_date IS NULL) AS nulos, count(DISTINCT object_date) AS distintos FROM staging.clean
UNION ALL
SELECT 'object_begin_date' AS atributo, count(*) FILTER (WHERE object_begin_date IS NULL) AS nulos, count(DISTINCT object_begin_date) AS distintos FROM staging.clean
UNION ALL
SELECT 'object_end_date' AS atributo, count(*) FILTER (WHERE object_end_date IS NULL) AS nulos, count(DISTINCT object_end_date) AS distintos FROM staging.clean
UNION ALL
SELECT 'medium' AS atributo, count(*) FILTER (WHERE medium IS NULL) AS nulos, count(DISTINCT medium) AS distintos FROM staging.clean
UNION ALL
SELECT 'dimensions' AS atributo, count(*) FILTER (WHERE dimensions IS NULL) AS nulos, count(DISTINCT dimensions) AS distintos FROM staging.clean
UNION ALL
SELECT 'credit_line' AS atributo, count(*) FILTER (WHERE credit_line IS NULL) AS nulos, count(DISTINCT credit_line) AS distintos FROM staging.clean
UNION ALL
SELECT 'geography_type' AS atributo, count(*) FILTER (WHERE geography_type IS NULL) AS nulos, count(DISTINCT geography_type) AS distintos FROM staging.clean
UNION ALL
SELECT 'city' AS atributo, count(*) FILTER (WHERE city IS NULL) AS nulos, count(DISTINCT city) AS distintos FROM staging.clean
UNION ALL
SELECT 'state' AS atributo, count(*) FILTER (WHERE state IS NULL) AS nulos, count(DISTINCT state) AS distintos FROM staging.clean
UNION ALL
SELECT 'county' AS atributo, count(*) FILTER (WHERE county IS NULL) AS nulos, count(DISTINCT county) AS distintos FROM staging.clean
UNION ALL
SELECT 'country' AS atributo, count(*) FILTER (WHERE country IS NULL) AS nulos, count(DISTINCT country) AS distintos FROM staging.clean
UNION ALL
SELECT 'region' AS atributo, count(*) FILTER (WHERE region IS NULL) AS nulos, count(DISTINCT region) AS distintos FROM staging.clean
UNION ALL
SELECT 'subregion' AS atributo, count(*) FILTER (WHERE subregion IS NULL) AS nulos, count(DISTINCT subregion) AS distintos FROM staging.clean
UNION ALL
SELECT 'locale' AS atributo, count(*) FILTER (WHERE locale IS NULL) AS nulos, count(DISTINCT locale) AS distintos FROM staging.clean
UNION ALL
SELECT 'locus' AS atributo, count(*) FILTER (WHERE locus IS NULL) AS nulos, count(DISTINCT locus) AS distintos FROM staging.clean
UNION ALL
SELECT 'excavation' AS atributo, count(*) FILTER (WHERE excavation IS NULL) AS nulos, count(DISTINCT excavation) AS distintos FROM staging.clean
UNION ALL
SELECT 'river' AS atributo, count(*) FILTER (WHERE river IS NULL) AS nulos, count(DISTINCT river) AS distintos FROM staging.clean
UNION ALL
SELECT 'classification' AS atributo, count(*) FILTER (WHERE classification IS NULL) AS nulos, count(DISTINCT classification) AS distintos FROM staging.clean
UNION ALL
SELECT 'rights_and_reproduction' AS atributo, count(*) FILTER (WHERE rights_and_reproduction IS NULL) AS nulos, count(DISTINCT rights_and_reproduction) AS distintos FROM staging.clean
UNION ALL
SELECT 'link_resource' AS atributo, count(*) FILTER (WHERE link_resource IS NULL) AS nulos, count(DISTINCT link_resource) AS distintos FROM staging.clean
UNION ALL
SELECT 'object_wikidata_url' AS atributo, count(*) FILTER (WHERE object_wikidata_url IS NULL) AS nulos, count(DISTINCT object_wikidata_url) AS distintos FROM staging.clean
UNION ALL
SELECT 'metadata_date' AS atributo, count(*) FILTER (WHERE metadata_date IS NULL) AS nulos, count(DISTINCT metadata_date) AS distintos FROM staging.clean
UNION ALL
SELECT 'repository' AS atributo, count(*) FILTER (WHERE repository IS NULL) AS nulos, count(DISTINCT repository) AS distintos FROM staging.clean
UNION ALL
SELECT 'tags' AS atributo, count(*) FILTER (WHERE tags IS NULL) AS nulos, count(DISTINCT tags) AS distintos FROM staging.clean
UNION ALL
SELECT 'tags_aat_url' AS atributo, count(*) FILTER (WHERE tags_aat_url IS NULL) AS nulos, count(DISTINCT tags_aat_url) AS distintos FROM staging.clean
UNION ALL
SELECT 'tags_wikidata_url' AS atributo, count(*) FILTER (WHERE tags_wikidata_url IS NULL) AS nulos, count(DISTINCT tags_wikidata_url) AS distintos FROM staging.clean;
SELECT department, count(*) FROM staging.clean GROUP BY department ORDER BY count(*) DESC LIMIT 30;
SELECT classification, count(*) FROM staging.clean GROUP BY classification ORDER BY count(*) DESC LIMIT 30;
SELECT culture, count(*) FROM staging.clean GROUP BY culture ORDER BY count(*) DESC LIMIT 30;
SELECT repository, count(*) FROM staging.clean GROUP BY repository ORDER BY count(*) DESC LIMIT 30;
SELECT object_name, count(*) FROM staging.clean GROUP BY object_name ORDER BY count(*) DESC LIMIT 30;
SELECT 'accession_year' AS atributo,min(accession_year::numeric),max(accession_year::numeric),avg(accession_year::numeric) FROM staging.clean WHERE accession_year ~ '^-?[0-9]+$';
SELECT 'object_begin_date' AS atributo,min(object_begin_date::numeric),max(object_begin_date::numeric),avg(object_begin_date::numeric) FROM staging.clean WHERE object_begin_date ~ '^-?[0-9]+$';
SELECT 'object_end_date' AS atributo,min(object_end_date::numeric),max(object_end_date::numeric),avg(object_end_date::numeric) FROM staging.clean WHERE object_end_date ~ '^-?[0-9]+$';
SELECT min(metadata_date::timestamp),max(metadata_date::timestamp) FROM staging.clean;
SELECT count(*) FROM staging.clean WHERE CASE WHEN object_begin_date ~ '^-?[0-9]{1,8}$' AND object_end_date ~ '^-?[0-9]{1,8}$' THEN object_begin_date::integer > object_end_date::integer ELSE false END;
SELECT constituent_id,count(DISTINCT artist_display_name) FROM staging.clean WHERE constituent_id IS NOT NULL GROUP BY constituent_id HAVING count(DISTINCT artist_display_name)>1 LIMIT 20;
SELECT count(*) FROM staging.clean WHERE artist_display_name LIKE '%|%' AND tags LIKE '%|%';

SELECT 'artist_credit' grupo, count(*) AS longitudes_distintas FROM staging.clean WHERE greatest(coalesce(cardinality(string_to_array(artist_role,'|')),0),coalesce(cardinality(string_to_array(artist_prefix,'|')),0),coalesce(cardinality(string_to_array(artist_display_name,'|')),0),coalesce(cardinality(string_to_array(artist_display_bio,'|')),0),coalesce(cardinality(string_to_array(artist_suffix,'|')),0),coalesce(cardinality(string_to_array(artist_alpha_sort,'|')),0),coalesce(cardinality(string_to_array(artist_nationality,'|')),0),coalesce(cardinality(string_to_array(artist_begin_date,'|')),0),coalesce(cardinality(string_to_array(artist_end_date,'|')),0),coalesce(cardinality(string_to_array(artist_gender,'|')),0),coalesce(cardinality(string_to_array(artist_ulan_url,'|')),0),coalesce(cardinality(string_to_array(artist_wikidata_url,'|')),0)) <> least(coalesce(cardinality(string_to_array(artist_role,'|')),0),coalesce(cardinality(string_to_array(artist_prefix,'|')),0),coalesce(cardinality(string_to_array(artist_display_name,'|')),0),coalesce(cardinality(string_to_array(artist_display_bio,'|')),0),coalesce(cardinality(string_to_array(artist_suffix,'|')),0),coalesce(cardinality(string_to_array(artist_alpha_sort,'|')),0),coalesce(cardinality(string_to_array(artist_nationality,'|')),0),coalesce(cardinality(string_to_array(artist_begin_date,'|')),0),coalesce(cardinality(string_to_array(artist_end_date,'|')),0),coalesce(cardinality(string_to_array(artist_gender,'|')),0),coalesce(cardinality(string_to_array(artist_ulan_url,'|')),0),coalesce(cardinality(string_to_array(artist_wikidata_url,'|')),0));

SELECT 'geography' grupo, count(*) AS longitudes_distintas FROM staging.clean WHERE greatest(coalesce(cardinality(string_to_array(geography_type,'|')),0),coalesce(cardinality(string_to_array(city,'|')),0),coalesce(cardinality(string_to_array(state,'|')),0),coalesce(cardinality(string_to_array(county,'|')),0),coalesce(cardinality(string_to_array(country,'|')),0),coalesce(cardinality(string_to_array(region,'|')),0),coalesce(cardinality(string_to_array(subregion,'|')),0),coalesce(cardinality(string_to_array(locale,'|')),0),coalesce(cardinality(string_to_array(locus,'|')),0),coalesce(cardinality(string_to_array(excavation,'|')),0),coalesce(cardinality(string_to_array(river,'|')),0)) <> least(coalesce(cardinality(string_to_array(geography_type,'|')),0),coalesce(cardinality(string_to_array(city,'|')),0),coalesce(cardinality(string_to_array(state,'|')),0),coalesce(cardinality(string_to_array(county,'|')),0),coalesce(cardinality(string_to_array(country,'|')),0),coalesce(cardinality(string_to_array(region,'|')),0),coalesce(cardinality(string_to_array(subregion,'|')),0),coalesce(cardinality(string_to_array(locale,'|')),0),coalesce(cardinality(string_to_array(locus,'|')),0),coalesce(cardinality(string_to_array(excavation,'|')),0),coalesce(cardinality(string_to_array(river,'|')),0));

SELECT 'tag' grupo, count(*) AS longitudes_distintas FROM staging.clean WHERE greatest(coalesce(cardinality(string_to_array(tags,'|')),0),coalesce(cardinality(string_to_array(tags_aat_url,'|')),0),coalesce(cardinality(string_to_array(tags_wikidata_url,'|')),0)) <> least(coalesce(cardinality(string_to_array(tags,'|')),0),coalesce(cardinality(string_to_array(tags_aat_url,'|')),0),coalesce(cardinality(string_to_array(tags_wikidata_url,'|')),0));

SELECT count(DISTINCT repository) repositorios,count(*) FILTER(WHERE link_resource LIKE '%/' || object_id) url_derivable FROM staging.clean;
