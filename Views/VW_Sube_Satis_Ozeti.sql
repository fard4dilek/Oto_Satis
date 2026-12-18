CREATE   VIEW [dbo].[VW_Sube_Satis_Ozeti]
AS
SELECT
    sb.[Sube_id],
    sb.[Sube_adi],
    sb.[Sube_iletisim],
    COUNT(s.[Satis_id]) AS [Arac_Sayisi],
    ISNULL(SUM(s.[Arac_Fiyat]), 0) AS [Toplam_Portfoy_Degeri],
    ISNULL(AVG(s.[Arac_Fiyat]), 0) AS [Ortalama_Arac_Fiyati]
FROM [dbo].[Subeler] AS sb
LEFT JOIN [dbo].[Arac_Satis] AS s ON sb.[Sube_id] = s.[Arac_konumu]
GROUP BY sb.[Sube_id], sb.[Sube_adi], sb.[Sube_iletisim];
