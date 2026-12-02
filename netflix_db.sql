create database netflix_db;

use netflix_db;

create table netflix(
show_id int,
title varchar(1000),
director varchar(1000),
cast varchar(1000),
country varchar(1000),
date_added varchar(1000),
release_year int,
rating varchar(1000),
duration varchar(1000),
listed_in varchar(1000),
description varchar(1000),
type varchar(1000)
);
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/netflix_titles_nov_2019.csv'
into table netflix
fields terminated by','
enclosed by '"'
lines terminated by '\r\n'
ignore 1 lines;

show variables like "secure_file_priv"