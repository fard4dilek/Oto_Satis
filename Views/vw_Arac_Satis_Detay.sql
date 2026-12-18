CREATE   VIEW dbo.vw_Arac_Satis_Detay
AS
SELECT
    s.Satis_id,
    m.MarkaAdi AS Marka,
    s.Arac_Model AS Model,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    s.Arac_Fiyat AS Fiyat,
    s.Arac_Beygir AS Beygir,
    s.Arac_Motor_Hacim_Cc AS Motor_Cc,
    ISNULL(h.Agir_Hasar_Kaydi, N'Hayır') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'Belirtilmemiş') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari, 0) AS Tramer_Tutari,
    s.Randevulu,
    p.Plaka_No
FROM dbo.Arac_Satis s
LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
OUTER APPLY (
    SELECT TOP 1
        x.Agir_Hasar_Kaydi,
        x.Hasar_Aciklamasi,
        x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY
        CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END,
        x.Hasar_id DESC
) h;
