
SELECT *
, COUNT(client_id) OVER(
                        PARTITION BY client_id
) AS cnt
FROM chats;

SELECT *
, COUNT(*) OVER(
                        PARTITION BY master_id
                        ORDER BY master_id
) AS cnt
FROM chats;

-- ROWS и RANGE нужна дл€ проведени€ вычеслений, но не сразу со всей группой, а с еЄ част€ми. Ќапример скольз€щее окно

SELECT *
, COUNT(client_id) OVER(
                        PARTITION BY client_id
                        ORDER BY client_id ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING
) AS cnt
FROM chats;

-------------------------------------------------------------

SELECT *
, COUNT(project_id) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id 
) AS cnt
, SUM(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id 
) AS sm
, AVG(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id 
) AS av
, MIN(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id 
) AS mn
, MAX(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id 
) AS mx
FROM crc_projects_materials;




---------------------------------

SELECT *
, ROW_NUMBER() OVER(
                        PARTITION BY project_id
                        ORDER BY project_id 
) AS rn
FROM crc_projects_materials;


-- RANK похож на ROW_NUMBER, но одинакоые записи имеют один ранг (номер ранга в уме увеличиваем)
-- DENSE_RANK тоже самое что и и RANK, но нумераци€ без разрывово

SELECT *
, RANK() OVER(
                        PARTITION BY project_id
                        ORDER BY quantity
) AS rnk
FROM crc_projects_materials;


-- NTILE просто делит таблицу на примерно равное количество групп

SELECT *
, NTILE(4) OVER(
                        ORDER BY project_id
) AS rnk
FROM crc_projects_materials;


-------------------------------

SELECT *
, LAG(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id
) AS lg
, LEAD(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id
) AS ld
, FIRST_VALUE(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id
) AS fv
, LAST_VALUE(quantity) OVER(
                        PARTITION BY project_id
                        ORDER BY project_id
) AS lv
FROM crc_projects_materials;


















SELECT *
, SUM(quantity) OVER(
                        ORDER BY quantity ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS sm

FROM crc_projects_materials;