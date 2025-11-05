CREATE TABLE library.books(
book_id SERIAL PRIMARY KEY,
title VARCHAR(100) NOT NULL,
author VARCHAR(50) NOT NULL,
published_year INT,
price NUMERIC(10, 2)
);

-- câu lệnh xem tất cả các database
SELECT datname FROM pg_database WHERE datistemplate = false;

-- câu lệnh xem tất cả các Schemas trong database
SELECT schema_name FROM information_schema.schemata;

-- xem cấu trúc của bảng Books
SELECT 
      column_name, 
	  data_type,
      is_nullable,
	  column_default
	FROM information_schema.columns
	WHERE table_schema = 'library'
	AND table_name = 'books';
					

