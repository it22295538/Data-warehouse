-- ================================
-- 1. DATE DIMENSION SCRIPT
-- ================================
CREATE TABLE DimDate (
    date_sk INT PRIMARY KEY,
    date DATE,
    day INT,
    month INT,
    year INT,
    quarter INT,
    day_name VARCHAR(10),
    week_of_year INT,
    is_weekend BIT
);

-- Example insert (you'll loop this in ETL)
INSERT INTO DimDate
VALUES (20230401, '2023-04-01', 1, 4, 2023, 2, 'Saturday', 13, 1);