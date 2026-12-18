-- also make sp_Takas_Insert return NewId for consistency
CREATE   PROCEDURE [dbo].[sp_Takas_Insert]
    @Takas_Istenen_Arac_ID INT,
    @Musteri_id INT = NULL,
    @Musteri_Ad_Soyad NVARCHAR(120),
    @Musteri_Telefon NVARCHAR(20),
    @Musteri_Arac_Bilgisi NVARCHAR(150),
    @Musteri_Arac_Yil INT,
    @Musteri_Arac_KM INT,
    @Teklif_Turu NVARCHAR(20),
    @Uste_Verilen_Fiyat DECIMAL(12, 0) = 0,
    @Teklif_Durumu NVARCHAR(30) = N'Beklemede',
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Teklif_Turu = N'Kafa Kafaya'
        SET @Uste_Verilen_Fiyat = 0;

    INSERT INTO dbo.Takas_Teklifleri
        (Takas_Istenen_Arac_ID, Musteri_id, Musteri_Ad_Soyad, Musteri_Telefon,
         Musteri_Arac_Bilgisi, Musteri_Arac_Yil, Musteri_Arac_KM,
         Teklif_Turu, Uste_Verilen_Fiyat, Teklif_Durumu, Aciklama)
    VALUES
        (@Takas_Istenen_Arac_ID, @Musteri_id, @Musteri_Ad_Soyad, @Musteri_Telefon,
         @Musteri_Arac_Bilgisi, @Musteri_Arac_Yil, @Musteri_Arac_KM,
         @Teklif_Turu, @Uste_Verilen_Fiyat, @Teklif_Durumu, @Aciklama);
    SELECT CAST(SCOPE_IDENTITY() AS INT) AS NewId;
END
