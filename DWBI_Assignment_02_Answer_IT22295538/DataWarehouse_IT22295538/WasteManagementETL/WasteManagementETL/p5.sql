
CREATE PROCEDURE dbo.UpdateDimBin
    @bin_id varchar(10),
    @first_collection_date DATE = NULL,
    @last_collection_date DATE = NULL,
    @avg_weight_kg FLOAT = NULL,
    @avg_fill_percentage FLOAT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Check if record exists
    IF EXISTS (SELECT 1 FROM DimBin WHERE bin_id = @bin_id)
    BEGIN
        -- Update existing record (only non-null parameters will update fields)
        UPDATE DimBin SET
            first_collection_date = ISNULL(@first_collection_date, first_collection_date),
            last_collection_date = ISNULL(@last_collection_date, last_collection_date),
            avg_weight_kg = ISNULL(@avg_weight_kg, avg_weight_kg),
            avg_fill_percentage = ISNULL(@avg_fill_percentage, avg_fill_percentage),
            last_updated_date = GETDATE()  -- Always update this timestamp
        WHERE 
            bin_id = @bin_id;
    END
    ELSE
    BEGIN
        -- Insert new record
        -- For new bins, set first_collection_date = last_collection_date if not provided
        DECLARE @effective_first_date DATE = ISNULL(@first_collection_date, @last_collection_date);
        
        INSERT INTO DimBin (
            bin_id,
            first_collection_date,
            last_collection_date,
            avg_weight_kg,
            avg_fill_percentage,
            last_updated_date
        )
        VALUES (
            @bin_id,
            @effective_first_date,
            @last_collection_date,
            @avg_weight_kg,
            @avg_fill_percentage,
            GETDATE()
        );
    END
END;