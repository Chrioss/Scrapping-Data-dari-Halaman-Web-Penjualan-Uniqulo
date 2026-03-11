--Bukti
--Membuat database
create database Milestone1;

--Membuat table staging
CREATE TABLE staging (id SERIAL PRIMARY KEY,nama_produk VARCHAR, gender VARCHAR,harga INTEGER,rating FLOAT);
select * from  staging;
--Import table dari csv ke staging
copy staging (nama_produk, gender, harga, rating)
FROM 'C:\Temp\Milestone1.csv'
DELIMITER ','
CSV HEADER;
select * from staging;

--Karena data tidak diperlukan normalisasi maka tidak diperlukan membuat tabel data baru