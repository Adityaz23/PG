-- DB -> Schems -> Table -> rows
-- if not is going to prevent the error if the schema is already created.
CREATE SCHEMA IF NOT EXISTS basics;

CREATE EXTENSION IF NOT EXISTS pgcrypto; -- this extension would be use to create the UUID for the different users.

-- query -> You can write the query directly form the terminal as well but the terminal should be the psql one ->

SELECT schema_name
FROM information_schema.schemata -- this is a system view a built in view which will give us the information about our database
ORDER BY schema_name;

--  schema_name
--------------------
-- basics
-- information_schema
-- pg_catalog
-- pg_toast
-- public
-- This is the output of the above code which shows us the current schema which is *basics* which we just created.
-- The information_schema is the standard postgres metadata schema.
-- pg_catalog is the internal postgres schema.
-- pg_toast internal namespace for the a dedicated TOAST -> The Oversized-Attribute Storage Technique.
-- public is the default schema which every database would have.
