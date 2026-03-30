-- Выборка

-- Проекция
SELECT fio FROM clients 

-- Селекция
SELECT * FROM Orders WHERE Client_id=2;
SELECT * FROM Orders WHERE Client_id>2;
SELECT * FROM Orders WHERE Client_id<2;
SELECT * FROM Orders WHERE Master_id>=2;
SELECT * FROM Orders WHERE Master_id<=2;
SELECT * FROM Orders WHERE Master_id!=2;
SELECT * FROM Orders WHERE Status_id IS NOT NULL;
SELECT * FROM Orders WHERE Status_id IS NULL;
SELECT * FROM schedules WHERE Description BETWEEN 'Description 2' AND 'Description 4';
SELECT * FROM Orders WHERE project_id IN (1, 3, 4);
SELECT * FROM schedules WHERE Description NOT IN ('Description 2');
SELECT * FROM schedules WHERE Description LIKE ('%ion 2');
SELECT * FROM schedules WHERE Description NOT LIKE ('%ion 2');



-- Соеденение

SELECT orders.order_name, orders.client_id, orders.master_id, statuses.name 
FROM statuses, orders
WHERE statuses.id = Orders.Status_id;

-- Объеденение
SELECT DISTINCT orders.order_name, orders.client_id, orders.master_id, statuses.name 
FROM orders INNER JOIN statuses
  ON statuses.id = Orders.Status_id
WHERE orders.order_name = 'orders name 2' 
   OR orders.order_name = 'orders name 3';
  
SELECT DISTINCT orders.order_name, orders.client_id, orders.master_id, statuses.name 
FROM orders INNER JOIN statuses
  ON statuses.id = Orders.Status_id
WHERE orders.order_name IN ('orders name 2', 'orders name 3');

SELECT DISTINCT orders.order_name
     , orders.client_id
     , orders.master_id
     , ( SELECT statuses.name
         FROM statuses
         WHERE statuses.id = Orders.Status_id ) AS status_name
FROM orders
WHERE orders.order_name IN ('orders name 2', 'orders name 3');

-- Пересечение
-- EXISTS - существует
SELECT clients.fio, chats.topic, masters.fio
FROM clients 
     INNER JOIN chats 
       ON clients.id = chats.client_id
     INNER JOIN masters
       ON chats.master_id = masters.id
WHERE masters.fio = 'M AB'
  AND EXISTS ( SELECT 1 -- внутрене объеденение
               FROM chats c 
                    INNER JOIN masters m 
                      ON c.master_id = m.id 
               WHERE clients.id = c.client_id -- связь с верхней выборкой
                 AND m.fio = 'M AD') -- условие
;


-- Разность
SELECT clients.fio, chats.topic, masters.fio
FROM clients 
     INNER JOIN chats 
       ON clients.id = chats.client_id
     INNER JOIN masters
       ON chats.master_id = masters.id
WHERE (masters.fio = 'M AB' OR masters.fio = 'M AA') -- Скобко класические
  AND NOT EXISTS ( SELECT 1 -- внeтрене объеденение
               FROM chats c 
                    INNER JOIN masters m 
                      ON c.master_id = m.id 
               WHERE clients.id = c.client_id -- связь с верхней выборкой
                 AND m.fio = 'M AD') -- условие
;

-- Группировка
SELECT client_id, COUNT(*) AS count 
FROM chats
GROUP BY client_id;

SELECT client_id, COUNT(*) AS count
FROM chats
GROUP BY client_id 
HAVING COUNT(*) > 1;

SELECT t1.client_id, t1.cnt
FROM (
SELECT client_id, COUNT(*) AS cnt
FROM chats
GROUP BY client_id) t1
WHERE t1.cnt > 1
;

SELECT project_id, SUM(quantity) AS suum
FROM crc_projects_materials
GROUP BY project_id;


-- Сортировка
SELECT * FROM Materials ORDER BY name;
SELECT * FROM Materials ORDER BY name DESC;


-- Деление

SELECT c.fio AS client_fio, m.fio AS master_fio, ch.topic
FROM chats ch
     INNER JOIN clients c
       ON ch.client_id = c.id
     INNER JOIN masters m 
       ON ch.master_id = m.id 
WHERE NOT EXISTS (
        SELECT NULL
        FROM ( SELECT ch0.client_id, ch0.master_id
               FROM chats ch0
               WHERE NOT EXISTS ( 
                       SELECT NULL
                       FROM ( SELECT c0.id AS client_id, m0.id AS master_id
                              FROM clients c0,
                                   masters m0
                              WHERE m0.fio IN ('M AB', 'M AD') ) all_pair
                        WHERE ch0.client_id = all_pair.client_id
                          AND ch0.master_id = all_pair.master_id ) ) not_exists_pair 
        WHERE ch.client_id = not_exists_pair.client_id
          AND ch.master_id = not_exists_pair.master_id )
;









