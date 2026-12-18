CREATE   VIEW [dbo].[VW_En_Pahali_Araclar]
AS
SELECT TOP (100) PERCENT
    s.[Satis_id],
    mk.[MarkaAdi],
    s.[Arac_Model],
    s.[Arac_Yil],
    s.[Arac_Kilometre],
    v.[Vites_tipi],
    y.[Yakit_turu],
    k.[Karoseri_tip],
    sb.[Sube_adi],
    d.[Arac_Durum],
    s.[Arac_Fiyat]
FROM [dbo].[Arac_Satis] AS s
INNER JOIN [dbo].[Arac_Marka] AS mk ON s.[Arac_Marka] = mk.[Marka_id]
INNER JOIN [dbo].[Arac_Vites] AS v ON s.[Arac_Vites] = v.[Vites_id]
INNER JOIN [dbo].[Arac_Yakit_Tipi] AS y ON s.[Arac_Yakit] = y.[Yakit_id]
INNER JOIN [dbo].[Arac_Karoseri] AS k ON s.[Arac_Karoseri] = k.[Karoseri_id]
INNER JOIN [dbo].[Subeler] AS sb ON s.[Arac_konumu] = sb.[Sube_id]
INNER JOIN [dbo].[Arac_Durum] AS d ON s.[Arac_Durum] = d.[Durum_id]
ORDER BY s.[Arac_Fiyat] DESC;
