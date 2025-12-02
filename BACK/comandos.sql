BEGIN
  -- Borrar Vistas
  FOR v IN (SELECT view_name FROM user_views) LOOP
    EXECUTE IMMEDIATE 'DROP VIEW ' || v.view_name;
  END LOOP;

  -- Borrar Triggers
  FOR tr IN (SELECT trigger_name FROM user_triggers) LOOP
    EXECUTE IMMEDIATE 'DROP TRIGGER ' || tr.trigger_name;
  END LOOP;

  -- Borrar Procedimientos
  FOR p IN (SELECT object_name FROM user_objects WHERE object_type = 'PROCEDURE') LOOP
    EXECUTE IMMEDIATE 'DROP PROCEDURE ' || p.object_name;
  END LOOP;

  -- Borrar Funciones
  FOR f IN (SELECT object_name FROM user_objects WHERE object_type = 'FUNCTION') LOOP
    EXECUTE IMMEDIATE 'DROP FUNCTION ' || f.object_name;
  END LOOP;

  -- Borrar Paquetes
  FOR pkg IN (SELECT object_name FROM user_objects WHERE object_type = 'PACKAGE') LOOP
    EXECUTE IMMEDIATE 'DROP PACKAGE ' || pkg.object_name;
  END LOOP;

  -- Borrar Secuencias
  FOR s IN (SELECT sequence_name FROM user_sequences) LOOP
    EXECUTE IMMEDIATE 'DROP SEQUENCE ' || s.sequence_name;
  END LOOP;

  -- Borrar Sinónimos (si los hay)
  FOR syn IN (SELECT synonym_name FROM user_synonyms) LOOP
    EXECUTE IMMEDIATE 'DROP SYNONYM ' || syn.synonym_name;
  END LOOP;

  -- Borrar Tablas (con constraints en cascada)
  FOR t IN (SELECT table_name FROM user_tables) LOOP
    EXECUTE IMMEDIATE 'DROP TABLE ' || t.table_name || ' CASCADE CONSTRAINTS';
  END LOOP;

END;
/
