CREATE TABLE DimComplaint (
    complaint_sk INT PRIMARY KEY IDENTITY(1,1),
    complaint_id INT,
    bin_id VARCHAR(10),
    type VARCHAR(50),
    timestamp DATETIME,
    status VARCHAR(50),
    citizen_id VARCHAR(10),
    effective_date DATE,
    expiry_date DATE,
    is_current BIT
);
