-- Trigger: [dbo].[trg_Arac_Satis_Log]
-- Tablo: [Arac_Satis]
-- Kaynak: Oto_Satis / localhost\SQLEXPRESS

CREATE   TRIGGER [dbo].[trg_Arac_Satis_Log]
ON [dbo].[Arac_Satis]
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- Yeni eklenen ilanlar
    IF EXISTS (SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO dbo.Arac_Satis_Log
            (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Aciklama)
        SELECT
            i.Satis_id,
            N'INSERT',
            i.Arac_Model,
            i.Arac_Fiyat,
            i.Randevulu,
            N'Yeni arac ilani eklendi'
        FROM inserted i;
    END

    -- Guncellenen ilanlar
    IF EXISTS (SELECT 1 FROM inserted) AND EXISTS (SELECT 1 FROM deleted)
    BEGIN
        INSERT INTO dbo.Arac_Satis_Log
            (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Aciklama)
        SELECT
            i.Satis_id,
            N'UPDATE',
            i.Arac_Model,
            i.Arac_Fiyat,
            i.Randevulu,
            N'Mevcut arac ilani guncellendi'
        FROM inserted i;
    END

    -- Silinen ilanlar (FK nedeniyle Satis_id NULL yazilir)
    IF EXISTS (SELECT 1 FROM deleted) AND NOT EXISTS (SELECT 1 FROM inserted)
    BEGIN
        INSERT INTO dbo.Arac_Satis_Log
            (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Aciklama)
        SELECT
            NULL,
            N'DELETE',
            d.Arac_Model,
            d.Arac_Fiyat,
            d.Randevulu,
            N'Arac ilani silindi (Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')'
        FROM deleted d;
    END
END;
GO
