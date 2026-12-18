/* Karoseri tipine gore en cok / en az bulunan modeller */
CREATE   PROCEDURE dbo.sp_Rapor_KaroseriModelEnCok
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 15
        ISNULL(kr.Karoseri_tip, N'(Bilinmiyor)') AS Karoseri,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        COUNT(*) AS IlanSayisi,
        CAST(AVG(s.Arac_Fiyat) AS decimal(18,0)) AS OrtalamaFiyat
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    GROUP BY kr.Karoseri_tip, m.MarkaAdi, s.Arac_Model
    ORDER BY COUNT(*) DESC, kr.Karoseri_tip, m.MarkaAdi, s.Arac_Model;
END
