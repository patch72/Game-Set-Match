set echo off
-- one way or another connecting as sys doesn't work from outside the container
conn sys/oracle@localhost:1521/freepdb1 as sysdba
set echo on
