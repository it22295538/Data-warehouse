

CREATE TABLE DimBin (
    bin_id VARCHAR(10) PRIMARY KEY,
    first_collection_date DATE,
    last_collection_date DATE,
    avg_weight_kg FLOAT,
    avg_fill_percentage FLOAT
);

ALTER TABLE DimBin
ADD last_updated_date DATETIME DEFAULT GETDATE();

