# CONSTRAINT ИМЯ - ограничение с именем uk_materials_name. Свойство UNIQUE для столбца name
ALTER TABLE materials ADD CONSTRAINT uk_materials_name UNIQUE(name);

ALTER TABLE crc_projects_materials ADD CONSTRAINT ch_crs_quantity_high_low CHECK(quantity > 0 AND quantity < 1000);

ALTER TABLE clients ADD COLUMN email varchar(40);
ALTER TABLE clients ADD CONSTRAINT ch_clients_mail CHECK(email LIKE '%@gmail.com' OR email LIKE '%@mail.com');


ALTER TABLE clients CONVERT TO CHARACTER set utf8;
ALTER TABLE clients CONVERT TO CHARACTER set utf8;

ALTER TABLE chats ADD CONSTRAINT uk_chat UNIQUE(client_id, master_id)
ALTER TABLE crc_projects_materials ADD CONSTRAINT uk_crc_projects_materials UNIQUE(project_id, material_id)
ALTER TABLE orders ADD CONSTRAINT uk_project_ids UNIQUE(project_id)
