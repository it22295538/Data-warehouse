



CREATE table FactWasteOperations (

	operation_sk INT PRIMARY KEY IDENTITY(1,1),

    -- Dimension Foreign Keys
    date_sk INT NOT NULL FOREIGN KEY REFERENCES DimDate(date_sk),
    bin_id VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES DimBin(bin_id),
    truck_sk INT NOT NULL FOREIGN KEY REFERENCES DimTruck(truck_sk),
    driver_sk INT NOT NULL FOREIGN KEY REFERENCES DimDriver(driver_sk),
    maintenance_sk INT NULL FOREIGN KEY REFERENCES DimMaintenance(maintenance_sk),
    complaint_sk INT NULL FOREIGN KEY REFERENCES DimComplaint(complaint_sk),
    
    -- Degenerate Dimensions
    collection_id VARCHAR(20) NOT NULL,  -- comes from Collections table
    zone_id varchar(10) NOT NULL,                -- from Collections
    
    
    collection_weight_kg NUMERIC(10,2),        
    bin_fill_percentage NUMERIC(5,2),          
   

    
    days_since_last_collection INT,             
    maintenance_age_days INT,                   
 

    
    -- Auditing
    load_timestamp DATETIME DEFAULT GETDATE(),  -- for ETL audit trail

  
);



