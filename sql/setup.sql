LOAD 'pgextwlist';
ALTER SYSTEM SET session_preload_libraries='pgextwlist';
ALTER SYSTEM SET extwlist.extensions='citext,earthdistance,pg_trgm,pg_stat_statements,insert_username';
\set testdir `pwd` '/test-scripts'
ALTER SYSTEM SET extwlist.custom_path=:'testdir';
SELECT pg_reload_conf();

DO LANGUAGE plpgsql $$
BEGIN
    CREATE ROLE mere_mortal;
EXCEPTION WHEN duplicate_object THEN
    NULL;
END $$;
