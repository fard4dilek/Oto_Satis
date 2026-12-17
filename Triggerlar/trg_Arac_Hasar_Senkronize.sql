-- Trigger: [dbo].[trg_Arac_Hasar_Senkronize]
-- Tablo: [Arac_Hasar]
-- Kaynak: Oto_Satis / localhost\SQLEXPRESS


CREATE TRIGGER dbo.trg_Arac_Hasar_Senkronize
ON dbo.Arac_Hasar
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE s
    SET s.Hasar_Kaydi = i.Hasar_id
    FROM dbo.Arac_Satis s
    INNER JOIN inserted i ON s.Satis_id = i.Satis_id
    WHERE i.Satis_id IS NOT NULL
      AND s.Hasar_Kaydi <> i.Hasar_id;
END;
GO
