
CREATE TABLE DimDriver (
    driver_sk INT PRIMARY KEY IDENTITY(1,1),
    driver_id VARCHAR(10),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    license_class VARCHAR(5),
    hire_date DATE,
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200),
    effective_date DATE,
    expiry_date DATE,
    is_current BIT
);
