CREATE   TRIGGER [dbo].[trg_Arac_Satis_Log]
ON [dbo].[Arac_Satis]
AFTER INSERT, UPDATE, DELETE
AS
 BEGIN
 SET NOCOUNT ON;
 IF EXISTS (SELECT 1 FROM inserted) AND NOT EXISTS (SELECT 1 FROM deleted)
  BEGIN
 INSERT INTO dbo.Arac_Satis_Log
 (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Plaka_No, Aciklama)
 SELECT
 i.Satis_id,
 N'INSERT',
 i.Arac_Model,
 i.Arac_Fiyat,
 i.Randevulu,
 p.Plaka_No,
 N'ALIM | Yeni araç ilanı eklendi'
 FROM inserted i
 LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = i.Satis_id;
 END
 IF EXISTS (SELECT 1 FROM inserted) AND EXISTS (SELECT 1 FROM deleted)
 BEGIN
 INSERT INTO dbo.Arac_Satis_Log
 (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Plaka_No, Aciklama)
 SELECT
 i.Satis_id,
 N'UPDATE',
 i.Arac_Model,
 i.Arac_Fiyat,
 i.Randevulu,
 p.Plaka_No,
 N'GÜNCELLEME | Mevcut araç ilanı güncellendi'
 FROM inserted i
 LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = i.Satis_id;
 END
 IF EXISTS (SELECT 1 FROM deleted) AND NOT EXISTS (SELECT 1 FROM inserted)
 BEGIN
 UPDATE l
 SET l.Arac_Model = d.Arac_Model,
     l.Arac_Fiyat = d.Arac_Fiyat,
     l.Randevulu = d.Randevulu
 FROM dbo.Arac_Satis_Log l
 INNER JOIN deleted d
 ON l.Islem_Tipi = N'DELETE'
 AND l.Aciklama LIKE N'%(Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')%'
 WHERE l.Arac_Model IS NULL OR l.Arac_Fiyat IS NULL OR l.Randevulu IS NULL;
 INSERT INTO dbo.Arac_Satis_Log
 (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Plaka_No, Aciklama)
 SELECT
 NULL,
 N'DELETE',
 d.Arac_Model,
 d.Arac_Fiyat,
 d.Randevulu,
 p.Plaka_No,
 N'SATIŞ | İlan silindi (Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')'
 FROM deleted d
 LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = d.Satis_id
 WHERE NOT EXISTS (
 SELECT 1 FROM dbo.Arac_Satis_Log l
 WHERE l.Islem_Tipi = N'DELETE'
 AND l.Aciklama LIKE N'%(Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')%'
 );
 END
 END;
