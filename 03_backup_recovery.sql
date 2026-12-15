/*
=================================================
PARTE 3 - BACKUP E RECOVERY
=================================================

Backup do banco de dados ecommerce realizado através
do MySQL Workbench utilizando a opção Data Export.

Configurações utilizadas:

- Export to Self-Contained File
- Dump Stored Procedures and Functions
- Dump Events
- Dump Triggers

Arquivo gerado:

Dump20261215.sql

-------------------------------------------------
COMANDO EQUIVALENTE UTILIZANDO MYSQLDUMP
-------------------------------------------------

mysqldump -u root -p ecommerce > ecommerce_backup.sql

-------------------------------------------------
BACKUP COMPLETO
-------------------------------------------------

mysqldump -u root -p ^
--routines ^
--events ^
--triggers ^
ecommerce > ecommerce_completo.sql

-------------------------------------------------
RECOVERY
-------------------------------------------------

CREATE DATABASE ecommerce_restore;

mysql -u root -p ecommerce_restore < ecommerce_backup.sql

=================================================
FIM DO SCRIPT
=================================================
*/