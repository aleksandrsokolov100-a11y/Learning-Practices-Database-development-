INSERT INTO clients (fio) 
VALUES ('C AA')
     , ('C AB')
     , ('C AC')
     , ('C AD')
;

INSERT INTO masters (fio) 
VALUES ('M AA')
     , ('M AB')
     , ('M AC')
     , ('M AD')
;


INSERT INTO materials (name, info) Values ('Material 1', 'Mat info 1');
INSERT INTO materials (name, info) Values ('Material 2', 'Mat info 2');
INSERT INTO materials (name, info) Values ('Material 3', 'Mat info 3');
INSERT INTO materials (name, info) Values ('Material 4', 'Mat info 4');

INSERT INTO projects (story, style, info) Values ('Story 1', 'Style 1', 'PR info 1');
INSERT INTO projects (story, style, info) Values ('Story 2', 'Style 2', 'PR info 2');
INSERT INTO projects (story, style, info) Values ('Story 3', 'Style 3', 'PR info 3');
INSERT INTO projects (story, style, info) Values ('Story 4', 'Style 4', 'PR info 4');


INSERT INTO chats (topic, client_id, master_id)
select 'Chat topic 1'
     , (select id from clients where fio = 'C AA')
     , (select id from masters where fio = 'M AA')
UNION ALL -- объеденяет строки из запросов
select 'Chat topic 2'
     , (select id from clients where fio = 'C AB')
     , (select id from masters where fio = 'M AC')
union all
select 'Chat topic 3'
     , (select id from clients where fio = 'C AD')
     , (select id from masters where fio = 'M AB')
union all
select 'Chat topic 4'
     , (select id from clients where fio = 'C AD')
     , (select id from masters where fio = 'M AD')
;


INSERT INTO messages (chat_id, is_client_master, message_date, message_text)
Values (1, 1, '2000-01-01', "message text 1"), (2, 1, '2000-01-02', "message text 2") 
, (1, 1, '2000-02-03', "message text 3"), (2, 0, '2000-02-01', "message text 4") 
, (2, 0, '2000-03-10', "message text 5"), (1, 0, '2000-03-12', "message text 6");


INSERT INTO crc_projects_materials (project_id, material_id, quantity)
Values (1, 1, 1.0), (1, 3, 1.5)
, (1, 4, 2.0), (2, 2, 2.5)
, (2, 1, 3.0), (3, 3, 3.5);

INSERT INTO orders (order_name, client_id, master_id, status_id, project_id, info)
Values ('orders name 1', 1, 1, 1, 1, 'Description 1')
     , ('orders name 2', 2, 3, 2, 2, 'Description 2')
     , ('orders name 3', 4, 2, 3, 4, 'Description 3');

INSERT INTO schedules (master_id, work_date, description)
Values (1, '2000-01-01', 'Description 1'), (1, '2000-01-02', 'Description 2')
, (1, '2000-01-03', 'Description 3'), (2, '2000-01-01', 'Description 4')
, (2, '2000-01-10', 'Description 5'), (2, '2000-01-12', 'Description 6');