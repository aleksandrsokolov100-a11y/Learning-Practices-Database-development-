-- Процедура


CREATE DEFINER = 'root'@'localhost'


ALTER TABLE clients ADD COLUMN temp_1 int;

-- Внизу есть с коментами 

CREATE PROCEDURE create_temp_1()
BEGIN
  DECLARE done INT DEFAULT FALSE;
  DECLARE cl_fio, calc_temp_1 varchar(45);
  DECLARE client_id int;
  DECLARE cur CURSOR FOR
                SELECT clients.id, clients.fio
                FROM clients;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

  OPEN cur;
  read_table: LOOP
    FETCH cur INTO client_id, cl_fio;
    IF done THEN
      LEAVE read_table;
    END IF; 

    IF cl_fio LIKE '%AA%' THEN
      set calc_temp_1 = 1;
    ELSEIF cl_fio LIKE '%AB%' THEN
      set calc_temp_1 = 2;
    ELSEIF cl_fio LIKE '%AC%' THEN
      set calc_temp_1 = 3;
    ELSE 
      set calc_temp_1 = 4;
    END IF;

    UPDATE clients
      set temp_1 = calc_temp_1
    WHERE id = client_id;
             
  END LOOP;
  CLOSE cur;
             
END;
call create_temp_1();
SELECT * FROM clients

-- Функция
DROP FUNCTION IF EXISTS who_talk_with_client;

CREATE FUNCTION who_talk_with_client (client_fio varchar(45))
  RETURNS longtext
  DETERMINISTIC
BEGIN
  DECLARE otvet longtext;
  DECLARE m_fio varchar(45);
  DECLARE done INT DEFAULT FALSE;
  DECLARE cur CURSOR FOR
                      SELECT masters.fio 
                      FROM masters 
                          INNER JOIN chats 
                            ON chats.master_id = masters.id
                          INNER JOIN clients
                            ON clients.id = chats.client_id
                      WHERE clients.fio = client_fio;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
  OPEN cur;
  read_table: LOOP
    FETCH cur INTO m_fio;
    IF done THEN
      LEAVE read_table;
    END IF;
    
    set otvet = CONCAT_WS(', ', otvet, m_fio);  
  END LOOP;
  CLOSE cur;

  RETURN otvet;
END

SELECT who_talk_with_client('C AD');






-- Тригер

CREATE TABLE client_insert_logs(
  id int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  client_id  int NOT NULL,
  client_fio varchar(45) NOT NULL,
  create_time timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP()
)

CREATE TRIGGER trg_clients_log
AFTER INSERT ON clients 
FOR EACH ROW
BEGIN
  INSERT INTO client_insert_logs (client_id, client_fio) VALUES (NEW.ID, NEW.fio);
END

INSERT INTO clients (fio) 
VALUES ('C AE')
     , ('C AF')
;





SELECT masters.fio 
FROM masters 
    INNER JOIN chats 
      ON chats.master_id = masters.id
    INNER JOIN clients
      ON clients.id = chats.client_id
WHERE clients.fio = "C AD";





CREATE PROCEDURE create_temp_1()
BEGIN
  DECLARE done INT DEFAULT FALSE;
  DECLARE cl_fio, calc_temp_1 varchar(45);
  DECLARE client_id int;
  DECLARE cur CURSOR FOR
                SELECT clients.id, clients.fio
                FROM clients;
  /* Обработчик окончания курсора через  HANDLER*/
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

  OPEN cur;

  read_table: LOOP
    /* получение следующей записи  */
    FETCH cur INTO client_id, cl_fio;
    /* проверка окончания выборки данных */
    IF done THEN
      LEAVE read_table;
    END IF; 

    IF cl_fio LIKE '%AA%' THEN
      set calc_temp_1 = 1;
    ELSEIF cl_fio LIKE '%AB%' THEN
      set calc_temp_1 = 2;
    ELSEIF cl_fio LIKE '%AC%' THEN
      set calc_temp_1 = 3;
    ELSE 
      set calc_temp_1 = 4;
    END IF;

    UPDATE clients
      set temp_1 = calc_temp_1
    WHERE id = client_id;
             
  END LOOP;

  CLOSE cur;
             
END;