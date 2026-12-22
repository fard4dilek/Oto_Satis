	CREATE   PROCEDURE dbo.sp_Arac_Plaka_SelectBySatisId

   @Satis_id INT
    AS
   BEGIN
  SET NOCOUNT ON;
 SELECT TOP 1 Plaka_id, Satis_id, Plaka_No, Kayit_Tarihi
  FROM dbo.Arac_Plaka
    WHERE Satis_id = @Satis_id;
END
