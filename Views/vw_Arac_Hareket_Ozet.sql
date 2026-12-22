CREATE   VIEW dbo.vw_Arac_Hareket_Ozet
AS
 SELECT
 CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
 N'ALIM' AS Islem_Turu,
 l.Satis_id,
 COALESCE(NULLIF(l.Plaka_No, N''), p.Plaka_No, N'-') AS Plaka,
 CASE WHEN s.Satis_id IS NOT NULL THEN CASE WHEN ISNULL(s.Arac_Model, N'') LIKE ISNULL(m.MarkaAdi, N'#') + N'%' THEN ISNULL(s.Arac_Model, N'') ELSE ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, N'') END ELSE ISNULL(l.Arac_Model, N'-') END AS Arac_Bilgisi,
 s.Arac_Yil AS Yil,
 s.Arac_Kilometre AS Kilometre,
 CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
 ISNULL(d.Arac_Durum, N'-') AS Durum,
 ISNULL(k.Kimden, N'-') AS Kimden,
 ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
 ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
 ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
 N'-' AS Yerine_Gelen_Arac,
 CASE WHEN ISNULL(l.Aciklama, N'') LIKE N'%ALIM%' THEN l.Aciklama ELSE N'ALIM | ' + ISNULL(l.Aciklama, N'') END AS Aciklama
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
 SELECT
 CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
 N'SATIŞ' AS Islem_Turu,
 l.Satis_id,
 COALESCE(NULLIF(l.Plaka_No, N''), p.Plaka_No, N'-') AS Plaka,
 CASE WHEN s.Satis_id IS NOT NULL THEN CASE WHEN ISNULL(s.Arac_Model, N'') LIKE ISNULL(m.MarkaAdi, N'#') + N'%' THEN ISNULL(s.Arac_Model, N'') ELSE ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, N'') END ELSE ISNULL(l.Arac_Model, N'-') END AS Arac_Bilgisi,
 s.Arac_Yil AS Yil,
 s.Arac_Kilometre AS Kilometre,
 CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
 ISNULL(d.Arac_Durum, N'-') AS Durum,
 ISNULL(k.Kimden, N'-') AS Kimden,
 ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
 ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
 ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
 N'-' AS Yerine_Gelen_Arac,
 CASE WHEN ISNULL(l.Aciklama, N'') LIKE N'%SATIŞ%' OR ISNULL(l.Aciklama, N'') LIKE N'%SATIS%' THEN l.Aciklama ELSE N'SATIŞ | ' + ISNULL(l.Aciklama, N'') END AS Aciklama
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
 SELECT
 CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
 N'TAKAS' AS Islem_Turu,
 l.Satis_id,
 COALESCE(NULLIF(l.Plaka_No, N''), p.Plaka_No, N'-') AS Plaka,
 ISNULL(l.Arac_Model, CASE WHEN s.Satis_id IS NOT NULL THEN s.Arac_Model ELSE N'-' END) AS Arac_Bilgisi,
 s.Arac_Yil AS Yil,
 s.Arac_Kilometre AS Kilometre,
 CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
 ISNULL(d.Arac_Durum, N'-') AS Durum,
 ISNULL(k.Kimden, N'-') AS Kimden,
 ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
 ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
 ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
 ISNULL(l.Arac_Model, CASE WHEN s.Satis_id IS NOT NULL THEN s.Arac_Model ELSE N'-' END) AS Yerine_Gelen_Arac,
 CASE WHEN ISNULL(l.Aciklama, N'') LIKE N'TAKAS |%' THEN l.Aciklama ELSE LEFT(N'TAKAS | ' + ISNULL(l.Aciklama, N''), 250) END AS Aciklama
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
 WHERE l.Islem_Tipi = N'TAKAS_ONAY'
 UNION ALL
 SELECT
 CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
 N'SATIŞ' AS Islem_Turu,
 CASE WHEN CHARINDEX(N'Eski Satis_id=', ISNULL(l.Aciklama, N'')) > 0
 THEN TRY_CONVERT(int, REPLACE(SUBSTRING(l.Aciklama, CHARINDEX(N'Eski Satis_id=', l.Aciklama) + LEN(N'Eski Satis_id='), 20), N')', N''))
 ELSE l.Satis_id END AS Satis_id,
 COALESCE(NULLIF(l.Plaka_No, N''), N'-') AS Plaka,
 ISNULL(l.Arac_Model, N'-') AS Arac_Bilgisi,
 NULL AS Yil,
 NULL AS Kilometre,
 CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
 N'Satıldı' AS Durum,
 N'-' AS Kimden,
 N'-' AS Agir_Hasar_Kaydi,
 N'-' AS Hasar_Aciklamasi,
 0 AS Tramer_Tutari,
 N'-' AS Yerine_Gelen_Arac,
 CASE WHEN ISNULL(l.Aciklama, N'') LIKE N'%SATIŞ%' OR ISNULL(l.Aciklama, N'') LIKE N'%SATIS%' THEN l.Aciklama ELSE N'SATIŞ | ' + ISNULL(l.Aciklama, N'') END AS Aciklama
 FROM dbo.Arac_Satis_Log l
 WHERE l.Islem_Tipi IN (N'DELETE', N'SATIS')
 AND (l.Islem_Tipi = N'SATIS' OR NOT EXISTS (
 SELECT 1 FROM dbo.Arac_Satis_Log s2
 WHERE s2.Islem_Tipi = N'SATIS'
 AND CHARINDEX(N'Eski Satis_id=', ISNULL(s2.Aciklama, N'')) > 0
 AND CHARINDEX(N'Eski Satis_id=', ISNULL(l.Aciklama, N'')) > 0
 AND TRY_CONVERT(int, REPLACE(SUBSTRING(s2.Aciklama, CHARINDEX(N'Eski Satis_id=', s2.Aciklama) + LEN(N'Eski Satis_id='), 20), N')', N''))
 = TRY_CONVERT(int, REPLACE(SUBSTRING(l.Aciklama, CHARINDEX(N'Eski Satis_id=', l.Aciklama) + LEN(N'Eski Satis_id='), 20), N')', N''))
 ))
 UNION ALL
 SELECT
 CAST(tt.Teklif_Tarihi AS datetime) AS Islem_Tarihi,
 CASE
 WHEN tt.Teklif_Durumu = N'Onaylandi' THEN N'TAKAS (Onaylandı)'
 WHEN tt.Teklif_Durumu = N'Reddedildi' THEN N'TAKAS (Reddedildi)'
 ELSE N'TAKAS (Beklemede)' END AS Islem_Turu,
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
 LEFT(N'TAKAS | ' + ISNULL(tt.Musteri_Ad_Soyad, N'') + N' | ' + ISNULL(tt.Teklif_Durumu, N'') +
 CASE WHEN ISNULL(tt.Aciklama, N'') = N'' THEN N'' ELSE N' | ' + tt.Aciklama END, 250) AS Aciklama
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
