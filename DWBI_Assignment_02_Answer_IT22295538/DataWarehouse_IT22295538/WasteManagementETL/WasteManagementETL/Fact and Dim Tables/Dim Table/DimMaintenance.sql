

CREATE TABLE DimMaintenance (
    maintenance_sk INT PRIMARY KEY IDENTITY(1,1),
    record_id INT,
    truck_id INT foreign key references DimTruck(truck_sk),
    service_date DATE,
    service_type VARCHAR(100),
    cost FLOAT,
    notes VARCHAR(255),
    maintenance_year INT,
    maintenance_month INT

);


ALTER TABLE DimMaintenance
ADD 
    effective_date DATE NOT NULL DEFAULT GETDATE(),
    expiry_date DATE NULL,
    is_current BIT NOT NULL DEFAULT 1
    
