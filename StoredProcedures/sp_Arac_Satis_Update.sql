CREATE   PROCEDURE dbo.sp_Arac_Satis_Update
    @Satis_id INT,
    @Arac_Marka int,
    @Arac_Model nvarchar(50),
    @Arac_Vites int,
    @Arac_Yakit int,
    @Arac_Karoseri int,
    @Hasar_Kaydi int,
    @Arac_konumu int,
    @Arac_Mensei int,
    @Arac_Kilometre int,
    @Arac_Yil int,
    @Arac_Takas int,
    @Arac_Kimden int,
    @Arac_Renk int,
    @Arac_Cekis int,
    @Arac_Durum int,
    @Arac_Fiyat decimal(12,0),
    @Arac_Beygir int,
    @Arac_Motor_Hacim_Cc int,
    @Randevulu nvarchar(200),
    @Plaka_No nvarchar(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE [dbo].[Arac_Satis]
    SET
        [Arac_Marka] = @Arac_Marka,
        [Arac_Model] = @Arac_Model,
        [Arac_Vites] = @Arac_Vites,
        [Arac_Yakit] = @Arac_Yakit,
        [Arac_Karoseri] = @Arac_Karoseri,
        [Hasar_Kaydi] = @Hasar_Kaydi,
        [Arac_konumu] = @Arac_konumu,
        [Arac_Mensei] = @Arac_Mensei,
        [Arac_Kilometre] = @Arac_Kilometre,
        [Arac_Yil] = @Arac_Yil,
        [Arac_Takas] = @Arac_Takas,
        [Arac_Kimden] = @Arac_Kimden,
        [Arac_Renk] = @Arac_Renk,
        [Arac_Cekis] = @Arac_Cekis,
        [Arac_Durum] = @Arac_Durum,
        [Arac_Fiyat] = @Arac_Fiyat,
        [Arac_Beygir] = @Arac_Beygir,
        [Arac_Motor_Hacim_Cc] = @Arac_Motor_Hacim_Cc,
        [Randevulu] = @Randevulu
    WHERE Satis_id = @Satis_id;
    EXEC dbo.sp_Arac_Plaka_Upsert @Satis_id = @Satis_id, @Plaka_No = @Plaka_No;
END
