CREATE   PROCEDURE dbo.sp_Takas_Update
    @Takas_ID INT,
    @Teklif_Turu NVARCHAR(20),
    @Uste_Verilen_Fiyat DECIMAL(12, 0),
    @Teklif_Durumu NVARCHAR(30),
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Teklif_Durumu = N'Reddedildi'
    BEGIN
        DELETE FROM dbo.Takas_Teklifleri WHERE Takas_ID = @Takas_ID;
        RETURN;
    END;

    IF @Teklif_Turu = N'Kafa Kafaya'
        SET @Uste_Verilen_Fiyat = 0;

    UPDATE dbo.Takas_Teklifleri
    SET Teklif_Turu = @Teklif_Turu,
        Uste_Verilen_Fiyat = @Uste_Verilen_Fiyat,
        Teklif_Durumu = @Teklif_Durumu,
        Aciklama = @Aciklama
    WHERE Takas_ID = @Takas_ID;

    IF @Teklif_Durumu = N'Onaylandı'
    BEGIN
        EXEC dbo.sp_Takas_OnaylaVeAktar @Takas_ID = @Takas_ID;
    END;
END;
