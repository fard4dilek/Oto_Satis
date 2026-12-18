CREATE   PROCEDURE [dbo].[sp_Arac_Satis_DeleteCascade]
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRAN;

    UPDATE dbo.Arac_Satis SET Hasar_Kaydi = NULL WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Arac_Randevu WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Randevular WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Takas_Teklifleri WHERE Takas_Istenen_Arac_ID = @Satis_id;
    DELETE FROM dbo.Arac_Hasar WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id;

    COMMIT;
END
