--Membuat Database
CREATE DATABASE M1_astari_puspita

--Memasukan table dari file CSV sebagai table staging
CREATE TABLE M1_astari_puspita (
	id SERIAL PRIMARY KEY,
	product_name VARCHAR(300),
	price INT,
	original_price INT,
	color VARCHAR(100),
	tag VARCHAR(100));

COPY M1_astari_puspita(product_name, price, original_price, color, tag)
FROM 'C:\temp\M1_astari_puspita.csv'
DELIMITER ','
CSV HEADER;

--Membuat table Normalisasi, dalam hal ini terdapat 3 data duplikat yaitu nama produk, warna produk, dan tag produk
CREATE TABLE all_product (
id SERIAL PRIMARY KEY,
product_name VARCHAR(300));

CREATE TABLE all_tag (
id SERIAL PRIMARY KEY,
tag VARCHAR(100));

CREATE TABLE all_color (
id SERIAL PRIMARY KEY,
color VARCHAR(100));

--Memasukkan data dari tabel staging
INSERT INTO all_product (product_name)
(SELECT
DISTINCT product_name
FROM M1_astari_puspita)

INSERT INTO all_tag (tag)
(SELECT
DISTINCT tag
FROM M1_astari_puspita)

INSERT INTO all_color (color)
(SELECT
DISTINCT color
FROM M1_astari_puspita)

--Membuat tabel utama
CREATE TABLE New_M1_astari_puspita
(
	id SERIAL PRIMARY KEY,
	product_id INT,
	price INT,
	original_price INT,
	color_id INT,
	tag_id INT);

INSERT INTO New_M1_astari_puspita (product_id, price, original_price, color_id, tag_id)
(SELECT p.id, m.price, m.original_price, c.id, t.id
FROM M1_astari_puspita m
LEFT JOIN all_product p on m.product_name = p.product_name
LEFT JOIN all_tag t on m.tag = t.tag
LEFT JOIN all_color c on m.color = c.color)

SELECT * FROM New_M1_astari_puspita

--Menjadikan beberapa kolom sebagai foreign key
ALTER TABLE New_M1_astari_puspita
	ADD constraint peoduct_id_fk FOREIGN KEY (product_id) references all_product(id);

ALTER TABLE New_M1_astari_puspita
	ADD constraint color_id_fk FOREIGN KEY (color_id) references all_color(id);
	
ALTER TABLE New_M1_astari_puspita
	ADD constraint tag_id_fk FOREIGN KEY (tag_id) references all_tag(id);