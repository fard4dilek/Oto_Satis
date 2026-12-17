-- Trigger: [dbo].[trg_Arac_Randevu_Insert]
-- Tablo: [Arac_Randevu]
-- Kaynak: Oto_Satis / localhost\SQLEXPRESS


CREATE   TRIGGER [dbo].[trg_Arac_Randevu_Insert]
ON [dbo].[Arac_Randevu]
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE s
    SET s.[Randevulu] = COALESCE(
        NULLIF(LTRIM(RTRIM(i.[Randevu_Notu])), N''),
        NULLIF(LTRIM(RTRIM(i.[Musteri_Ad_Soyad])), N''),
        N'Randevulu'
    )
    FROM [dbo].[Arac_Satis] AS s
    INNER JOIN inserted AS i ON s.[Satis_id] = i.[Satis_id];
END
GO
