-- Migracion de unicidad de usuarios.nick para gekko
-- Ejecutar con la base de datos seleccionada y revisar duplicados antes del ALTER.
SELECT DATABASE();
SELECT nick, COUNT(*) AS total
FROM usuarios
GROUP BY nick
HAVING COUNT(*) > 1;

SET @sql_nick_uq = (
    SELECT IF(
        COUNT(*) = 0,
        'ALTER TABLE usuarios ADD UNIQUE KEY usuarios_nick_uq (nick)',
        'SELECT 1'
    )
    FROM information_schema.statistics
    WHERE table_schema = DATABASE()
      AND table_name = 'usuarios'
      AND index_name = 'usuarios_nick_uq'
);
PREPARE stmt_nick_uq FROM @sql_nick_uq;
EXECUTE stmt_nick_uq;
DEALLOCATE PREPARE stmt_nick_uq;

SHOW CREATE TABLE usuarios;
