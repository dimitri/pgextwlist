select case
  when setting::int >= 160000 then 'PG 16+'
  end as "regression output for PG version"
from pg_settings where name = 'server_version_num';

set client_min_messages = debug;
set extwlist.custom_path = '';
set role mere_mortal;

-- in the hope insert_username stays at version 1.0 in PostgreSQL
create extension insert_username;
alter extension insert_username update;
comment on extension insert_username is 'snarky remark';
drop extension insert_username, insert_username;
