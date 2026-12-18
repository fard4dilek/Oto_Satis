CREATE   VIEW dbo.vw_Arac_Hareket_Ozet
AS
-- ALIM / EKLENEN ARACLAR (ilan ekleme = alim kabul)
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    N'Alim / Ilan Eklendi' AS Islem_Turu,
    l.Satis_id,
    ISNULL(p.Plaka_No, N'-') AS Plaka,
    ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, l.Arac_Model) AS Arac_Bilgisi,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    ISNULL(d.Arac_Durum, N'-') AS Durum,
    ISNULL(k.Kimden, N'-') AS Kimden,
    ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
OUTER APPLY (
    SELECT TOP 1 x.Agir_Hasar_Kaydi, x.Hasar_Aciklamasi, x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END, x.Hasar_id DESC
) h
WHERE l.Islem_Tipi = N'INSERT'

UNION ALL

-- SATILAN / GUNCELLEMEDE SATILDI DURUMUNA GECENLER
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    CASE WHEN d.Durum_id = 4 OR l.Randevulu LIKE N'%Sat%ld%' OR l.Aciklama LIKE N'%Sat%ld%' THEN N'Satis' ELSE N'Guncelleme' END AS Islem_Turu,
    l.Satis_id,
    ISNULL(p.Plaka_No, N'-') AS Plaka,
    ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, l.Arac_Model) AS Arac_Bilgisi,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    ISNULL(d.Arac_Durum, N'-') AS Durum,
    ISNULL(k.Kimden, N'-') AS Kimden,
    ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
OUTER APPLY (
    SELECT TOP 1 x.Agir_Hasar_Kaydi, x.Hasar_Aciklamasi, x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END, x.Hasar_id DESC
) h
WHERE l.Islem_Tipi = N'UPDATE'
  AND (d.Durum_id = 4 OR l.Randevulu LIKE N'%Sat%ld%' OR l.Aciklama LIKE N'%Sat%ld%' OR l.Aciklama LIKE N'%sat%')

UNION ALL

-- SATIS (manuel satildi islemi)
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    N'Satis (Ilan Kaldirildi)' AS Islem_Turu,
    TRY_CONVERT(int,
        REPLACE(
            REPLACE(
                RIGHT(l.Aciklama, CHARINDEX('=', REVERSE(l.Aciklama) + '=') ),
                ')',''
            ),'=',''
        )
    ) AS Satis_id,
    N'-' AS Plaka,
    ISNULL(l.Arac_Model, N'-') AS Arac_Bilgisi,
    NULL AS Yil,
    NULL AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    N'Satildi' AS Durum,
    N'-' AS Kimden,
    N'-' AS Agir_Hasar_Kaydi,
    N'-' AS Hasar_Aciklamasi,
    0 AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
WHERE l.Islem_Tipi = N'SATIS'

UNION ALL

-- SILINEN / KAYITTAN DUSEN (manuel satisla gelen DELETE kaydini gizle)
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    N'Silme / Kayit Dusme' AS Islem_Turu,
    l.Satis_id,
    N'-' AS Plaka,
    ISNULL(l.Arac_Model, N'-') AS Arac_Bilgisi,
    NULL AS Yil,
    NULL AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    N'-' AS Durum,
    N'-' AS Kimden,
    N'-' AS Agir_Hasar_Kaydi,
    N'-' AS Hasar_Aciklamasi,
    0 AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
WHERE l.Islem_Tipi = N'DELETE'
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.Arac_Satis_Log s2
      WHERE s2.Islem_Tipi = N'SATIS'
        AND s2.Aciklama LIKE N'%Eski Satis_id=%'
        AND l.Aciklama LIKE N'%Eski Satis_id=%'
        AND RIGHT(l.Aciklama, 20) = RIGHT(s2.Aciklama, 20)
  )

UNION ALL

-- TAKAS TEKLIFLERI
SELECT
    CAST(tt.Teklif_Tarihi AS datetime) AS Islem_Tarihi,
    CASE 
        WHEN tt.Teklif_Durumu = N'Onaylandi' THEN N'Takas (Onaylandi)'
        WHEN tt.Teklif_Durumu = N'Reddedildi' THEN N'Takas (Reddedildi)'
        ELSE N'Takas (Beklemede)' END AS Islem_Turu,
    tt.Takas_Istenen_Arac_ID AS Satis_id,
    ISNULL(p.Plaka_No, N'-') AS Plaka,
    ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, N'') AS Arac_Bilgisi,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    ISNULL(d.Arac_Durum, N'-') AS Durum,
    ISNULL(k.Kimden, N'-') AS Kimden,
    ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
    ISNULL(tt.Musteri_Arac_Bilgisi, N'-') + 
        CASE WHEN tt.Musteri_Arac_KM IS NULL THEN N'' ELSE N' (' + CAST(tt.Musteri_Arac_KM AS nvarchar(20)) + N' KM)' END
        AS Yerine_Gelen_Arac,
    ISNULL(tt.Musteri_Ad_Soyad, N'') + N' | ' + ISNULL(tt.Teklif_Durumu, N'') AS Aciklama
FROM dbo.Takas_Teklifleri tt
LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = tt.Takas_Istenen_Arac_ID
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
OUTER APPLY (
    SELECT TOP 1 x.Agir_Hasar_Kaydi, x.Hasar_Aciklamasi, x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END, x.Hasar_id DESC
) h;
