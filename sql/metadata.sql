-- In SSMS die gewünschte Datenbank auswählen. Nur sichtbare Metadaten.
SELECT s.name AS schema_name, o.name AS object_name, o.type_desc,
       c.column_id, c.name AS column_name, t.name AS type_name,
       c.max_length AS max_bytes, c.precision, c.scale, c.is_nullable,
       pk.key_ordinal AS pk_position, rs.name AS target_schema,
       ro.name AS target_table, rc.name AS target_column
FROM sys.objects AS o
JOIN sys.schemas AS s ON s.schema_id = o.schema_id
JOIN sys.columns AS c ON c.object_id = o.object_id
JOIN sys.types AS t ON t.user_type_id = c.user_type_id
LEFT JOIN sys.indexes AS i ON i.object_id = o.object_id AND i.is_primary_key = 1
LEFT JOIN sys.index_columns AS pk ON pk.object_id = i.object_id
 AND pk.index_id = i.index_id AND pk.column_id = c.column_id
LEFT JOIN sys.foreign_key_columns AS fk ON fk.parent_object_id = o.object_id
 AND fk.parent_column_id = c.column_id
LEFT JOIN sys.objects AS ro ON ro.object_id = fk.referenced_object_id
LEFT JOIN sys.schemas AS rs ON rs.schema_id = ro.schema_id
LEFT JOIN sys.columns AS rc ON rc.object_id = ro.object_id
 AND rc.column_id = fk.referenced_column_id
WHERE o.type IN ('U','V') AND o.is_ms_shipped = 0
ORDER BY s.name, o.name, c.column_id;
