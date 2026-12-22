CREATE   TRIGGER dbo.trg_Arac_Plaka_Delete
ON dbo.Arac_Plaka
AFTER DELETE
AS
BEGIN
 SET NOCOUNT ON;
 UPDATE l
 SET l.Plaka_No = d.Plaka_No
 FROM dbo.Arac_Satis_Log l
 INNER JOIN deleted d
 ON l.Islem_Tipi IN (N'DELETE', N'SATIS')
 AND l.Aciklama LIKE N'%(Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')%'
 WHERE l.Plaka_No IS NULL;
 INSERT INTO dbo.Arac_Satis_Log
 (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Plaka_No, Aciklama)
 SELECT
 NULL,
 N'DELETE',
 s.Arac_Model,
 s.Arac_Fiyat,
 s.Randevulu,
 d.Plaka_No,
 N'SATIŞ | İlan silindi (Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')'
 FROM deleted d
 LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = d.Satis_id
 WHERE NOT EXISTS (
 SELECT 1 FROM dbo.Arac_Satis_Log l
 WHERE l.Islem_Tipi = N'DELETE'
 AND l.Aciklama LIKE N'%(Eski Satis_id=' + CAST(d.Satis_id AS NVARCHAR(20)) + N')%'
 );
END;
