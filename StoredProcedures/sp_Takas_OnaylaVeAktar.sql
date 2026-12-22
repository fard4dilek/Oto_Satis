CREATE   PROCEDURE [dbo].[sp_Takas_OnaylaVeAktar]
@Takas_ID INT
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 BEGIN TRAN;
 DECLARE @EskiSatisId INT;
 DECLARE @MusteriAdSoyad NVARCHAR(120);
 DECLARE @MusteriArac NVARCHAR(150);
 DECLARE @MusteriYil INT;
 DECLARE @MusteriKM INT;
 DECLARE @TeklifTuru NVARCHAR(20);
 DECLARE @UsteFiyat DECIMAL(12, 0);
 DECLARE @EskiModel NVARCHAR(100);
 SELECT
 @EskiSatisId = Takas_Istenen_Arac_ID,
 @MusteriAdSoyad = Musteri_Ad_Soyad,
 @MusteriArac = Musteri_Arac_Bilgisi,
 @MusteriYil = Musteri_Arac_Yil,
 @MusteriKM = Musteri_Arac_KM,
 @TeklifTuru = Teklif_Turu,
 @UsteFiyat = Uste_Verilen_Fiyat
 FROM dbo.Takas_Teklifleri
 WHERE Takas_ID = @Takas_ID;
 IF @EskiSatisId IS NULL
 BEGIN
 ROLLBACK TRAN;
 RETURN;
 END;
 IF NOT EXISTS (SELECT 1 FROM dbo.Arac_Hasar)
 BEGIN
 INSERT INTO dbo.Arac_Hasar
 (Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari)
 VALUES
 (NULL, N'Genel', N'Varsayılan', N'Hayır', N'Hatasız boyasız', 0);
 END;
 DECLARE @MarkaId INT = (SELECT TOP 1 Marka_id FROM dbo.Arac_Marka ORDER BY Marka_id);
 DECLARE @VitesId INT = (SELECT TOP 1 Vites_id FROM dbo.Arac_Vites ORDER BY Vites_id);
 DECLARE @YakitId INT = (SELECT TOP 1 Yakit_id FROM dbo.Arac_Yakit_Tipi ORDER BY Yakit_id);
 DECLARE @KaroseriId INT = (SELECT TOP 1 Karoseri_id FROM dbo.Arac_Karoseri ORDER BY Karoseri_id);
 DECLARE @HasarId INT = (SELECT TOP 1 Hasar_id FROM dbo.Arac_Hasar ORDER BY Hasar_id);
 DECLARE @SubeId INT = (SELECT TOP 1 Sube_id FROM dbo.Subeler ORDER BY Sube_id);
 DECLARE @MenseiId INT = (SELECT TOP 1 mensei_id FROM dbo.Arac_Mensei ORDER BY mensei_id);
 DECLARE @TakasIdFk INT = (SELECT TOP 1 Takas_id FROM dbo.Arac_Takas ORDER BY Takas_id);
 DECLARE @KimdenId INT = (SELECT TOP 1 Kimden_id FROM dbo.Arac_Kimden ORDER BY Kimden_id);
 DECLARE @RenkId INT = (SELECT TOP 1 Renk_id FROM dbo.Arac_Renk ORDER BY Renk_id);
 DECLARE @CekisId INT = (SELECT TOP 1 cekis_id FROM dbo.Arac_Cekis_Tipi ORDER BY cekis_id);
 DECLARE @DurumId INT = (SELECT TOP 1 Durum_id FROM dbo.Arac_Durum ORDER BY Durum_id);
 DECLARE @IlkKelime NVARCHAR(100) = LTRIM(RTRIM(
 CASE WHEN CHARINDEX(N' ', LTRIM(RTRIM(@MusteriArac))) > 0
 THEN LEFT(LTRIM(RTRIM(@MusteriArac)), CHARINDEX(N' ', LTRIM(RTRIM(@MusteriArac))) - 1)
 ELSE LTRIM(RTRIM(@MusteriArac))
 END
 ));
 DECLARE @EslesenMarkaId INT = (
 SELECT TOP 1 Marka_id
 FROM dbo.Arac_Marka
 WHERE MarkaAdi LIKE @IlkKelime + N'%'
 );
 IF @EslesenMarkaId IS NOT NULL
 SET @MarkaId = @EslesenMarkaId;
 DECLARE @EskiFiyat DECIMAL(12, 0);
 DECLARE @EskiSubeId INT;
 SELECT TOP 1
 @EskiFiyat = Arac_Fiyat,
 @EskiSubeId = Arac_konumu,
 @EskiModel = Arac_Model
 FROM dbo.Arac_Satis
 WHERE Satis_id = @EskiSatisId;
 IF @EskiSubeId IS NOT NULL
 SET @SubeId = @EskiSubeId;
 DECLARE @YeniFiyat DECIMAL(12, 0) = ISNULL(@EskiFiyat, 500000);
 IF @TeklifTuru = N'Üste Para' AND @UsteFiyat > 0
 BEGIN
 SET @YeniFiyat = CASE WHEN (@YeniFiyat - @UsteFiyat) > 100000 THEN (@YeniFiyat - @UsteFiyat) ELSE 100000 END;
 END;
 INSERT INTO dbo.Arac_Satis
 (Arac_Marka, Arac_Model, Arac_Vites, Arac_Yakit, Arac_Karoseri, Hasar_Kaydi,
 Arac_konumu, Arac_Mensei, Arac_Kilometre, Arac_Yil, Arac_Takas, Arac_Kimden,
 Arac_Renk, Arac_Cekis, Arac_Durum, Arac_Fiyat, Arac_Beygir, Arac_Motor_Hacim_Cc, Randevulu)
 VALUES
 (@MarkaId, @MusteriArac, @VitesId, @YakitId, @KaroseriId, @HasarId,
 @SubeId, @MenseiId, @MusteriKM, @MusteriYil, @TakasIdFk, @KimdenId,
 @RenkId, @CekisId, @DurumId, @YeniFiyat, 110, 1598, N'Randevu Yok');
 DECLARE @YeniSatisId INT = CAST(SCOPE_IDENTITY() AS INT);
 INSERT INTO dbo.Arac_Satis_Log
 (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Aciklama)
 VALUES
 (@YeniSatisId, N'TAKAS_ONAY', @MusteriArac, @YeniFiyat, N'Randevu Yok',
 LEFT(N'TAKAS | Verilen: ' + ISNULL(@EskiModel, N'-') + N' | Yerine gelen: ' + ISNULL(@MusteriArac, N'-') +
 N' | ' + ISNULL(@MusteriAdSoyad, N'') + N' - ' + ISNULL(@TeklifTuru, N''), 250));
 DELETE FROM dbo.Takas_Teklifleri WHERE Takas_Istenen_Arac_ID = @EskiSatisId;
 DELETE FROM dbo.Arac_Randevu WHERE Satis_id = @EskiSatisId;
 DELETE FROM dbo.Randevular WHERE Satis_id = @EskiSatisId;
 UPDATE dbo.Arac_Satis
 SET Hasar_Kaydi = @HasarId
 WHERE Satis_id = @EskiSatisId;
 DELETE FROM dbo.Arac_Hasar WHERE Satis_id = @EskiSatisId;
 DELETE FROM dbo.Arac_Satis WHERE Satis_id = @EskiSatisId;
 COMMIT TRAN;
END;
