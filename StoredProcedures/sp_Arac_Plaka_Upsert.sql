CREATE   PROCEDURE dbo.sp_Arac_Plaka_Upsert
    @Satis_id INT,
    @Plaka_No NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.sp_Arac_Plaka_Update @Satis_id = @Satis_id, @Plaka_No = @Plaka_No;
END
