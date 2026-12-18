CREATE   VIEW dbo.VW_Takas_Teklifleri_Detay
AS
SELECT 
    t.Takas_ID,
    t.Takas_Istenen_Arac_ID,
    ISNULL(m.MarkaAdi, N'') + N' ' + a.Arac_Model AS Takas_Istenen_Arac,
    a.Arac_Fiyat AS Ilan_Fiyati,
    t.Musteri_Ad_Soyad,
    t.Musteri_Telefon,
    t.Musteri_Arac_Bilgisi,
    t.Musteri_Arac_Yil,
    t.Musteri_Arac_KM,
    t.Teklif_Turu,
    t.Uste_Verilen_Fiyat,
    CASE 
        WHEN t.Teklif_Turu = N'Kafa Kafaya' THEN N'Kafa Kafaya'
        ELSE N'Üste +' + CAST(CAST(t.Uste_Verilen_Fiyat AS BIGINT) AS NVARCHAR(20)) + N' TL'
    END AS Fiyat_Teklifi_Ozeti,
    t.Teklif_Durumu,
    t.Teklif_Tarihi,
    t.Aciklama
FROM dbo.Takas_Teklifleri t
INNER JOIN dbo.Arac_Satis a ON t.Takas_Istenen_Arac_ID = a.Satis_id
LEFT JOIN dbo.Arac_Marka m ON a.Arac_Marka = m.Marka_id;
