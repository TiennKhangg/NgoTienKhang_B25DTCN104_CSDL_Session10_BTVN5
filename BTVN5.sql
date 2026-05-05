CREATE DATABASE BTVNSS10_5;
USE BTVNSS10_5;
CREATE TABLE Records_North (
	Record_ID INT PRIMARY KEY,
	Patient_Name VARCHAR(100),
	Diagnosis TEXT,
	Record_Date DATE

);

CREATE TABLE Records_South (
	Record_ID INT PRIMARY KEY,
	Patient_Name VARCHAR(100),
	Diagnosis TEXT,
	Record_Date DATE
) ;

INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28' );
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28' );

CREATE VIEW National_Record_View AS
SELECT
	Record_ID, 
    Patient_Name, 
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT
	Record_ID, 
    Patient_Name, 
    Diagnosis,
    Record_Date, 
    Branch_Name ,
    'South' AS Branch_Name
FROM Records_South;

-- Vì sử dụng UNION ALL nên không mất dữ liệu 
/*
 Giải thích được sự khác biệt giữa UNION và UNION ALL Giải thích được sự khác biệt giữa UNION và UNION ALL :
 UNION : loại bỏ dòng trùng , hiệu năng chậm hơn
 UNION ALL : giữ tất cả, hiệu năng nhanh hơn, cơ chế là chỉ kết nối dư liệu
*/
