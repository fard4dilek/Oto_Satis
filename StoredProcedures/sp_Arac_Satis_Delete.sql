    CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Delete]

   @Satis_id int
    AS
   BEGIN
  SET NOCOUNT ON;
DELETE FROM [dbo].[Arac_Satis] WHERE [Satis_id] = @Satis_id;
	END
