CREATE   PROCEDURE dbo.sp_Arac_Satis_SatildiYap
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRAN;

    DECLARE @Model NVARCHAR(100), @Fiyat DECIMAL(18,0), @Randevulu NVARCHAR(400), @HasarId INT;
    SELECT @Model = Arac_Model, @Fiyat = Arac_Fiyat, @Randevulu = Randevulu, @HasarId = Hasar_Kaydi
    FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id;

    IF NOT EXISTS(SELECT 1 FROM dbo.Arac_Satis WHERE Satis_id=@Satis_id)
    BEGIN
        ROLLBACK;
        RAISERROR('Ilan bulunamadi.', 16, 1);
        RETURN;
    END

    -- Bagli kayitlari temizle (Arac_Plaka CASCADE, Arac_Satis_Log SET_NULL)
    DELETE FROM dbo.Arac_Randevu WHERE Satis_id = @Satis_id;
    IF OBJECT_ID('dbo.Randevular','U') IS NOT NULL
        DELETE FROM dbo.Randevular WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Takas_Teklifleri WHERE Takas_Istenen_Arac_ID = @Satis_id;

    -- Hasar_Kaydi NOT NULL + FK (Arac_Satis -> Arac_Hasar) oldugu icin:
    -- 1) baska kayitlarin bu hasar kaydina referansini kir (placeholder'a yonlendir)
    -- 2) ilani sil
    -- 3) artik referanssiz kalan hasar kaydini sil
    IF @HasarId IS NOT NULL
    BEGIN
        DECLARE @PlaceholderHasar INT;
        SELECT TOP 1 @PlaceholderHasar = Hasar_id
        FROM dbo.Arac_Hasar
        WHERE Hasar_id <> @HasarId
          AND Satis_id IS NULL
        ORDER BY Hasar_id;

        IF @PlaceholderHasar IS NULL
        BEGIN
            DECLARE @AnyMarka INT;
            SELECT TOP 1 @AnyMarka = Marka_id FROM dbo.Arac_Marka ORDER BY Marka_id;
            IF @AnyMarka IS NULL SET @AnyMarka = 1;
            INSERT INTO dbo.Arac_Hasar (Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari, Kayit_Tarihi)
            VALUES (NULL, @AnyMarka, N'-', N'Hayir', N'Sistem kaydi (placeholder)', 0, GETDATE());
            SET @PlaceholderHasar = SCOPE_IDENTITY();
        END

        UPDATE dbo.Arac_Satis
        SET Hasar_Kaydi = @PlaceholderHasar
        WHERE Hasar_Kaydi = @HasarId AND Satis_id <> @Satis_id;
    END

    DELETE FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Arac_Hasar WHERE Satis_id = @Satis_id OR (@HasarId IS NOT NULL AND Hasar_id = @HasarId);

    -- Satildi logu (Satis_id silindigi icin NULL, ID aciklamada tutulur)
    INSERT INTO dbo.Arac_Satis_Log (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Aciklama)
    VALUES (NULL, N'SATIS', @Model, @Fiyat, @Randevulu, N'Arac satildi - ilan kaldirildi (Eski Satis_id=' + CAST(@Satis_id AS NVARCHAR(20)) + N')');

    COMMIT;
END
