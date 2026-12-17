#!/usr/bin/env bash
cd ~/migration
sudo mysql -e "SET GLOBAL super_read_only = OFF; SET GLOBAL read_only = OFF; SELECT @@read_only, @@super_read_only;"
sudo mysql -t < row_count.sql
