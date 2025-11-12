ALTER TABLE FactWasteOperations
ADD 
    accm_txn_create_time DATETIME NOT NULL DEFAULT GETDATE(), -- set at load time
    accm_txn_complete_time DATETIME NULL,                     -- updated later
    txn_process_time_hours AS DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time); -- computed
