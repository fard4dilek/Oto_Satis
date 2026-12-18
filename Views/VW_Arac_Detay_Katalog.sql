CREATE   VIEW [dbo].[VW_Arac_Detay_Katalog]
AS
SELECT
    s.[Satis_id],
    mk.[MarkaAdi],
    s.[Arac_Model],
    s.[Arac_Yil],
    s.[Arac_Kilometre],
    s.[Arac_Beygir],
    s.[Arac_Motor_Hacim_Cc],
    v.[Vites_tipi],
    y.[Yakit_turu],
    k.[Karoseri_tip],
    h.[Agir_Hasar_Kaydi] AS [Hasar_Durumu],
    h.[Hasar_Aciklamasi],
    h.[Tramer_Tutari],
    mn.[mensei],
    t.[Takas],
    km.[Kimden],
    rn.[Arac_Renk],
    ck.[Arac_cekis],
    dr.[Arac_Durum],
    sb.[Sube_adi],
    s.[Arac_Fiyat],
    s.[Randevulu]
FROM [dbo].[Arac_Satis] AS s
INNER JOIN [dbo].[Arac_Marka] AS mk ON s.[Arac_Marka] = mk.[Marka_id]
INNER JOIN [dbo].[Arac_Vites] AS v ON s.[Arac_Vites] = v.[Vites_id]
INNER JOIN [dbo].[Arac_Yakit_Tipi] AS y ON s.[Arac_Yakit] = y.[Yakit_id]
INNER JOIN [dbo].[Arac_Karoseri] AS k ON s.[Arac_Karoseri] = k.[Karoseri_id]
INNER JOIN [dbo].[Arac_Hasar] AS h ON s.[Hasar_Kaydi] = h.[Hasar_id]
INNER JOIN [dbo].[Arac_Mensei] AS mn ON s.[Arac_Mensei] = mn.[mensei_id]
INNER JOIN [dbo].[Arac_Takas] AS t ON s.[Arac_Takas] = t.[Takas_id]
INNER JOIN [dbo].[Arac_Kimden] AS km ON s.[Arac_Kimden] = km.[Kimden_id]
INNER JOIN [dbo].[Arac_Renk] AS rn ON s.[Arac_Renk] = rn.[Renk_id]
INNER JOIN [dbo].[Arac_Cekis_Tipi] AS ck ON s.[Arac_Cekis] = ck.[cekis_id]
INNER JOIN [dbo].[Arac_Durum] AS dr ON s.[Arac_Durum] = dr.[Durum_id]
INNER JOIN [dbo].[Subeler] AS sb ON s.[Arac_konumu] = sb.[Sube_id];
