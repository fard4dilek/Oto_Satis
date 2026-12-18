CREATE   PROCEDURE dbo.sp_Rapor_EnCokSatilanArac
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH X AS (
        SELECT TOP 1 s.Arac_Marka, s.Arac_Model, COUNT(*) AS SatisAdedi
        FROM dbo.Arac_Satis s
        WHERE s.Arac_Durum = 4
        GROUP BY s.Arac_Marka, s.Arac_Model
        ORDER BY COUNT(*) DESC, s.Arac_Marka, s.Arac_Model
    )
    SELECT TOP 1
        x.SatisAdedi,
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu
    FROM X x
    JOIN dbo.Arac_Satis s ON s.Arac_Marka = x.Arac_Marka AND s.Arac_Model = x.Arac_Model AND s.Arac_Durum = 4
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY s.Satis_id DESC;
END
