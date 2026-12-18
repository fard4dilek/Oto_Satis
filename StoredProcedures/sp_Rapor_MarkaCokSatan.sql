/* Marka bazli cok satan / az satan */
CREATE   PROCEDURE dbo.sp_Rapor_MarkaCokSatan
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        ISNULL(m.MarkaAdi, N'(Bilinmiyor)') AS Marka,
        COUNT(*) AS SatisAdedi,
        CAST(SUM(s.Arac_Fiyat) AS decimal(18,0)) AS ToplamCiro,
        CAST(AVG(s.Arac_Fiyat) AS decimal(18,0)) AS OrtalamaFiyat
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    WHERE s.Arac_Durum = 4
    GROUP BY m.MarkaAdi
    ORDER BY COUNT(*) DESC, SUM(s.Arac_Fiyat) DESC;
END
