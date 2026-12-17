#!/usr/bin/env bash
cd ~/migration
sudo mysql -e "SELECT COUNT(*) AS total_tables FROM information_schema.tables WHERE table_schema='sakila' AND table_type='BASE TABLE';
               SELECT COUNT(*) AS total_views FROM information_schema.views WHERE table_schema='sakila';"
sudo mysql -t < row_count.sql | tee ketqua/source_count.txt
