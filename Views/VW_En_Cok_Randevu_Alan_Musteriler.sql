CREATE   VIEW [dbo].[VW_En_Cok_Randevu_Alan_Musteriler]
AS
SELECT
    m.[Musteri_id],
    m.[Musteri_Ad_Soyad],
    m.[Musteri_Telefon],
    COUNT(r.[Randevu_id]) AS [Toplam_Randevu],
    ISNULL(SUM(s.[Arac_Fiyat]), 0) AS [Ilgilenilen_Toplam_Tutar]
FROM [dbo].[Musteri] AS m
LEFT JOIN [dbo].[Randevular] AS r ON m.[Musteri_id] = r.[Musteri_id]
LEFT JOIN [dbo].[Arac_Satis] AS s ON r.[Satis_id] = s.[Satis_id]
GROUP BY m.[Musteri_id], m.[Musteri_Ad_Soyad], m.[Musteri_Telefon];
