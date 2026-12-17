-- Trigger: [dbo].[trg_Arac_Randevu_Delete]
-- Tablo: [Arac_Randevu]
-- Kaynak: Oto_Satis / localhost\SQLEXPRESS


CREATE   TRIGGER [dbo].[trg_Arac_Randevu_Delete]
ON [dbo].[Arac_Randevu]
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE s
    SET s.[Randevulu] = N'Randevu Yok'
    FROM [dbo].[Arac_Satis] AS s
    INNER JOIN deleted AS d ON s.[Satis_id] = d.[Satis_id]
    WHERE NOT EXISTS (
        SELECT 1
        FROM [dbo].[Arac_Randevu] AS ar
        WHERE ar.[Satis_id] = s.[Satis_id]
    );
END
GO
