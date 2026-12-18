/* Marka bazli en cok / en az bulunan */
CREATE   PROCEDURE dbo.sp_Rapor_MarkaEnCokBulunan
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        ISNULL(m.MarkaAdi, N'(Bilinmiyor)') AS Marka,
        COUNT(*) AS IlanSayisi,
        SUM(CASE WHEN d.Arac_Durum = N'Satıldı' THEN 1 ELSE 0 END) AS Satilan,
        SUM(CASE WHEN ISNULL(d.Arac_Durum,'') <> N'Satıldı' THEN 1 ELSE 0 END) AS Stokta
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    GROUP BY m.MarkaAdi
    ORDER BY COUNT(*) DESC, m.MarkaAdi;
END
