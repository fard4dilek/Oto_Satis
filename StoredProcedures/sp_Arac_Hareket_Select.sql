CREATE   PROCEDURE dbo.sp_Arac_Hareket_Select
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Arac_Hareket_Ozet
    ORDER BY Islem_Tarihi DESC, Satis_id DESC;
END
