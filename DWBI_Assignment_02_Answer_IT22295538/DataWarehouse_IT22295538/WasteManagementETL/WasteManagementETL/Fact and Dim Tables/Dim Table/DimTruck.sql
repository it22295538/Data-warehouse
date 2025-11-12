select * from DimDriver



CREATE TABLE DimTruck (
    truck_sk INT PRIMARY KEY IDENTITY(1,1),
    truck_id VARCHAR(10),
    purchase_date DATE,
    capacity_kg NUMERIC(10,2),
    current_driver_id INT  foreign key references DimDriver(driver_sk),
    status VARCHAR(20),
    effective_date DATE,
    expiry_date DATE,
    is_current BIT
);
