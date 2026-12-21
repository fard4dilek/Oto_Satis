-- Oto_Satis export (regenerated)
-- Generated: 2026-12-21T15:42:14
GO
/****** Object:  Table [dbo].[Arac_Cekis_Tipi]    Script Date: 21.12.2026 15:42:33 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Cekis_Tipi](
	[cekis_id] [int] IDENTITY(1,1) NOT NULL,
	[Arac_cekis] [nvarchar](50) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Cekis_Tipi] PRIMARY KEY CLUSTERED 
(
	[cekis_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Durum]    Script Date: 21.12.2026 15:42:51 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Durum](
	[Durum_id] [int] IDENTITY(1,1) NOT NULL,
	[Arac_Durum] [nvarchar](50) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Durum] PRIMARY KEY CLUSTERED 
(
	[Durum_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Hasar]    Script Date: 21.12.2026 15:42:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Hasar](
	[Hasar_id] [int] IDENTITY(1,1) NOT NULL,
	[Satis_id] [int] NULL,
	[Arac_Marka] [nvarchar](100) COLLATE Turkish_CI_AS NOT NULL,
	[Arac_Model] [nvarchar](100) COLLATE Turkish_CI_AS NOT NULL,
	[Agir_Hasar_Kaydi] [nvarchar](20) COLLATE Turkish_CI_AS NOT NULL,
	[Hasar_Aciklamasi] [nvarchar](500) COLLATE Turkish_CI_AS NOT NULL,
	[Tramer_Tutari] [decimal](12, 0) NOT NULL,
	[Kayit_Tarihi] [datetime] NOT NULL,
 CONSTRAINT [PK_Arac_Hasar] PRIMARY KEY CLUSTERED 
(
	[Hasar_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
ALTER TABLE [dbo].[Arac_Hasar] ADD  CONSTRAINT [DF_Arac_Hasar_Aciklama]  DEFAULT (N'Hatasız boyasız') FOR [Hasar_Aciklamasi]
GO
ALTER TABLE [dbo].[Arac_Hasar] ADD  CONSTRAINT [DF_Arac_Hasar_Tramer]  DEFAULT ((0)) FOR [Tramer_Tutari]
GO
ALTER TABLE [dbo].[Arac_Hasar] ADD  CONSTRAINT [DF_Arac_Hasar_Tarih]  DEFAULT (getdate()) FOR [Kayit_Tarihi]
GO
ALTER TABLE [dbo].[Arac_Hasar]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Hasar_AgirHasar] CHECK  (([Agir_Hasar_Kaydi]=N'Hayır' OR [Agir_Hasar_Kaydi]=N'Evet'))
GO
ALTER TABLE [dbo].[Arac_Hasar] CHECK CONSTRAINT [CK_Arac_Hasar_AgirHasar]
GO
ALTER TABLE [dbo].[Arac_Hasar]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Hasar_Tramer] CHECK  (([Tramer_Tutari]>=(0)))
GO
ALTER TABLE [dbo].[Arac_Hasar] CHECK CONSTRAINT [CK_Arac_Hasar_Tramer]
GO
/****** Object:  Trigger [dbo].[trg_Arac_Hasar_Senkronize]    Script Date: 21.12.2026 15:42:52 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE TRIGGER [dbo].[trg_Arac_Hasar_Senkronize]
ON [dbo].[Arac_Hasar]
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
ALTER TABLE [dbo].[Arac_Hasar] ENABLE TRIGGER [trg_Arac_Hasar_Senkronize]
GO
/****** Object:  Table [dbo].[Arac_Karoseri]    Script Date: 21.12.2026 15:42:53 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Karoseri](
	[Karoseri_id] [int] IDENTITY(1,1) NOT NULL,
	[Karoseri_tip] [nvarchar](40) COLLATE Turkish_CI_AS NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Karoseri_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Kimden]    Script Date: 21.12.2026 15:42:53 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Kimden](
	[Kimden_id] [int] IDENTITY(1,1) NOT NULL,
	[Kimden] [nvarchar](30) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Kimden] PRIMARY KEY CLUSTERED 
(
	[Kimden_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Marka]    Script Date: 21.12.2026 15:42:53 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Marka](
	[Marka_id] [int] IDENTITY(1,1) NOT NULL,
	[MarkaAdi] [nvarchar](50) COLLATE Turkish_CI_AS NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Marka_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Mensei]    Script Date: 21.12.2026 15:42:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Mensei](
	[mensei_id] [int] IDENTITY(1,1) NOT NULL,
	[mensei] [nvarchar](50) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Mensei] PRIMARY KEY CLUSTERED 
(
	[mensei_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Plaka]    Script Date: 21.12.2026 15:42:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Plaka](
	[Plaka_id] [int] IDENTITY(1,1) NOT NULL,
	[Satis_id] [int] NOT NULL,
	[Plaka_No] [nvarchar](20) COLLATE Turkish_CI_AS NULL,
	[Kayit_Tarihi] [datetime] NOT NULL,
 CONSTRAINT [PK_Arac_Plaka] PRIMARY KEY CLUSTERED 
(
	[Plaka_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_Arac_Plaka_SatisId] UNIQUE NONCLUSTERED 
(
	[Satis_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [UX_Arac_Plaka_PlakaNo_NotNull]    Script Date: 21.12.2026 15:42:54 ******/
CREATE UNIQUE NONCLUSTERED INDEX [UX_Arac_Plaka_PlakaNo_NotNull] ON [dbo].[Arac_Plaka]
(
	[Plaka_No] ASC
)
WHERE ([Plaka_No] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Arac_Plaka] ADD  CONSTRAINT [DF_Arac_Plaka_KayitTarihi]  DEFAULT (getdate()) FOR [Kayit_Tarihi]
GO
ALTER TABLE [dbo].[Arac_Plaka]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Plaka_Arac_Satis] FOREIGN KEY([Satis_id])
REFERENCES [dbo].[Arac_Satis] ([Satis_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Arac_Plaka] CHECK CONSTRAINT [FK_Arac_Plaka_Arac_Satis]
GO
/****** Object:  Table [dbo].[Arac_Randevu]    Script Date: 21.12.2026 15:42:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Randevu](
	[Arac_Randevu_id] [int] IDENTITY(1,1) NOT NULL,
	[Satis_id] [int] NOT NULL,
	[Musteri_id] [int] NOT NULL,
	[Randevu_id] [int] NULL,
	[Arac_Marka] [nvarchar](100) COLLATE Turkish_CI_AS NULL,
	[Arac_Model] [nvarchar](100) COLLATE Turkish_CI_AS NULL,
	[Arac_Yil] [int] NULL,
	[Iletisim_No] [nvarchar](50) COLLATE Turkish_CI_AS NULL,
	[Randevu_Notu] [nvarchar](400) COLLATE Turkish_CI_AS NULL,
	[Randevu_Tarihi] [datetime] NOT NULL,
	[Musteri_Ad_Soyad] [nvarchar](200) COLLATE Turkish_CI_AS NULL,
PRIMARY KEY CLUSTERED 
(
	[Arac_Randevu_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[Satis_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Index [IX_Arac_Randevu_Satis_id]    Script Date: 21.12.2026 15:42:54 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Randevu_Satis_id] ON [dbo].[Arac_Randevu]
(
	[Satis_id] ASC
)
INCLUDE([Musteri_Ad_Soyad],[Iletisim_No]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Arac_Randevu] ADD  DEFAULT (getdate()) FOR [Randevu_Tarihi]
GO
ALTER TABLE [dbo].[Arac_Randevu]  WITH CHECK ADD  CONSTRAINT [FK_AracRandevu_AracSatis] FOREIGN KEY([Satis_id])
REFERENCES [dbo].[Arac_Satis] ([Satis_id])
GO
ALTER TABLE [dbo].[Arac_Randevu] CHECK CONSTRAINT [FK_AracRandevu_AracSatis]
GO
ALTER TABLE [dbo].[Arac_Randevu]  WITH CHECK ADD  CONSTRAINT [FK_AracRandevu_Musteri] FOREIGN KEY([Musteri_id])
REFERENCES [dbo].[Musteri] ([Musteri_id])
GO
ALTER TABLE [dbo].[Arac_Randevu] CHECK CONSTRAINT [FK_AracRandevu_Musteri]
GO
ALTER TABLE [dbo].[Arac_Randevu]  WITH CHECK ADD  CONSTRAINT [FK_AracRandevu_Randevu] FOREIGN KEY([Randevu_id])
REFERENCES [dbo].[Randevular] ([Randevu_id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Arac_Randevu] CHECK CONSTRAINT [FK_AracRandevu_Randevu]
GO
/****** Object:  Trigger [dbo].[trg_Arac_Randevu_Delete]    Script Date: 21.12.2026 15:42:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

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
ALTER TABLE [dbo].[Arac_Randevu] ENABLE TRIGGER [trg_Arac_Randevu_Delete]
GO
/****** Object:  Trigger [dbo].[trg_Arac_Randevu_Insert]    Script Date: 21.12.2026 15:42:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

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
ALTER TABLE [dbo].[Arac_Randevu] ENABLE TRIGGER [trg_Arac_Randevu_Insert]
GO
/****** Object:  Table [dbo].[Arac_Renk]    Script Date: 21.12.2026 15:42:54 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Renk](
	[Renk_id] [int] IDENTITY(1,1) NOT NULL,
	[Arac_Renk] [nvarchar](50) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Renk] PRIMARY KEY CLUSTERED 
(
	[Renk_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Satis]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Satis](
	[Satis_id] [int] IDENTITY(1,1) NOT NULL,
	[Arac_Marka] [int] NOT NULL,
	[Arac_Model] [nvarchar](50) COLLATE Turkish_CI_AS NOT NULL,
	[Arac_Vites] [int] NOT NULL,
	[Arac_Yakit] [int] NOT NULL,
	[Arac_Karoseri] [int] NOT NULL,
	[Hasar_Kaydi] [int] NOT NULL,
	[Arac_konumu] [int] NOT NULL,
	[Arac_Mensei] [int] NOT NULL,
	[Arac_Kilometre] [int] NOT NULL,
	[Arac_Yil] [int] NOT NULL,
	[Arac_Takas] [int] NOT NULL,
	[Arac_Kimden] [int] NOT NULL,
	[Arac_Renk] [int] NOT NULL,
	[Arac_Cekis] [int] NOT NULL,
	[Arac_Durum] [int] NOT NULL,
	[Arac_Fiyat] [decimal](12, 0) NOT NULL,
	[Arac_Beygir] [int] NOT NULL,
	[Arac_Motor_Hacim_Cc] [int] NOT NULL,
	[Randevulu] [nvarchar](200) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Satis] PRIMARY KEY CLUSTERED 
(
	[Satis_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Index [IX_Arac_Satis_Fiyat]    Script Date: 21.12.2026 15:42:55 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Fiyat] ON [dbo].[Arac_Satis]
(
	[Arac_Fiyat] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Marka]    Script Date: 21.12.2026 15:42:55 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Marka] ON [dbo].[Arac_Satis]
(
	[Arac_Marka] ASC
)
INCLUDE([Arac_Model],[Arac_Fiyat],[Arac_Yil],[Arac_Durum]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Marka_Fiyat]    Script Date: 21.12.2026 15:42:55 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Marka_Fiyat] ON [dbo].[Arac_Satis]
(
	[Arac_Marka] ASC,
	[Arac_Fiyat] ASC
)
INCLUDE([Arac_Model],[Arac_Yil],[Arac_Kilometre],[Arac_Takas]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Sube_Durum]    Script Date: 21.12.2026 15:42:55 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Sube_Durum] ON [dbo].[Arac_Satis]
(
	[Arac_konumu] ASC,
	[Arac_Durum] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Yil_KM]    Script Date: 21.12.2026 15:42:55 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Yil_KM] ON [dbo].[Arac_Satis]
(
	[Arac_Yil] ASC,
	[Arac_Kilometre] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Arac_Satis] ADD  CONSTRAINT [DF_Arac_Satis_MotorCc_Yeni]  DEFAULT ((0)) FOR [Arac_Motor_Hacim_Cc]
GO
ALTER TABLE [dbo].[Arac_Satis] ADD  CONSTRAINT [DF_Arac_Satis_Randevulu]  DEFAULT (N'Randevu Yok') FOR [Randevulu]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Arac_Hasar] FOREIGN KEY([Hasar_Kaydi])
REFERENCES [dbo].[Arac_Hasar] ([Hasar_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Arac_Hasar]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Cekis] FOREIGN KEY([Arac_Cekis])
REFERENCES [dbo].[Arac_Cekis_Tipi] ([cekis_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Cekis]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Durum] FOREIGN KEY([Arac_Durum])
REFERENCES [dbo].[Arac_Durum] ([Durum_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Durum]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Karoseri] FOREIGN KEY([Arac_Karoseri])
REFERENCES [dbo].[Arac_Karoseri] ([Karoseri_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Karoseri]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Kimden] FOREIGN KEY([Arac_Kimden])
REFERENCES [dbo].[Arac_Kimden] ([Kimden_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Kimden]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Marka] FOREIGN KEY([Arac_Marka])
REFERENCES [dbo].[Arac_Marka] ([Marka_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Marka]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Mensei] FOREIGN KEY([Arac_Mensei])
REFERENCES [dbo].[Arac_Mensei] ([mensei_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Mensei]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Renk] FOREIGN KEY([Arac_Renk])
REFERENCES [dbo].[Arac_Renk] ([Renk_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Renk]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Sube] FOREIGN KEY([Arac_konumu])
REFERENCES [dbo].[Subeler] ([Sube_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Sube]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Takas] FOREIGN KEY([Arac_Takas])
REFERENCES [dbo].[Arac_Takas] ([Takas_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Takas]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Vites] FOREIGN KEY([Arac_Vites])
REFERENCES [dbo].[Arac_Vites] ([Vites_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Vites]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Yakit] FOREIGN KEY([Arac_Yakit])
REFERENCES [dbo].[Arac_Yakit_Tipi] ([Yakit_id])
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [FK_Arac_Satis_Yakit]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Satis_Beygir] CHECK  (([Arac_Beygir]>=(0)))
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [CK_Arac_Satis_Beygir]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Satis_Fiyat] CHECK  (([Arac_Fiyat]>=(0)))
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [CK_Arac_Satis_Fiyat]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Satis_Km] CHECK  (([Arac_Kilometre]>=(0)))
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [CK_Arac_Satis_Km]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Satis_MotorCC] CHECK  (([Arac_Motor_Hacim_Cc]>=(0)))
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [CK_Arac_Satis_MotorCC]
GO
ALTER TABLE [dbo].[Arac_Satis]  WITH CHECK ADD  CONSTRAINT [CK_Arac_Satis_Yil] CHECK  (([Arac_Yil]>=(1950) AND [Arac_Yil]<=(2027)))
GO
ALTER TABLE [dbo].[Arac_Satis] CHECK CONSTRAINT [CK_Arac_Satis_Yil]
GO
/****** Object:  Trigger [dbo].[trg_Arac_Satis_Log]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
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
ALTER TABLE [dbo].[Arac_Satis] ENABLE TRIGGER [trg_Arac_Satis_Log]
GO
/****** Object:  Table [dbo].[Arac_Satis_Log]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Satis_Log](
	[Log_Id] [int] IDENTITY(1,1) NOT NULL,
	[Satis_id] [int] NULL,
	[Islem_Tipi] [nvarchar](20) COLLATE Turkish_CI_AS NOT NULL,
	[Arac_Model] [nvarchar](100) COLLATE Turkish_CI_AS NULL,
	[Arac_Fiyat] [decimal](12, 0) NULL,
	[Randevulu] [nvarchar](400) COLLATE Turkish_CI_AS NULL,
	[Islem_Tarihi] [datetime] NOT NULL,
	[Aciklama] [nvarchar](250) COLLATE Turkish_CI_AS NULL,
PRIMARY KEY CLUSTERED 
(
	[Log_Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
ALTER TABLE [dbo].[Arac_Satis_Log] ADD  DEFAULT (getdate()) FOR [Islem_Tarihi]
GO
ALTER TABLE [dbo].[Arac_Satis_Log]  WITH CHECK ADD  CONSTRAINT [FK_Arac_Satis_Log_Arac_Satis] FOREIGN KEY([Satis_id])
REFERENCES [dbo].[Arac_Satis] ([Satis_id])
ON DELETE SET NULL
GO
ALTER TABLE [dbo].[Arac_Satis_Log] CHECK CONSTRAINT [FK_Arac_Satis_Log_Arac_Satis]
GO
/****** Object:  Table [dbo].[Arac_Takas]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Takas](
	[Takas_id] [int] IDENTITY(1,1) NOT NULL,
	[Takas] [nvarchar](6) COLLATE Turkish_CI_AS NOT NULL,
 CONSTRAINT [PK_Arac_Takas] PRIMARY KEY CLUSTERED 
(
	[Takas_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Vites]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Vites](
	[Vites_id] [int] IDENTITY(1,1) NOT NULL,
	[Vites_tipi] [nvarchar](40) COLLATE Turkish_CI_AS NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Vites_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Arac_Yakit_Tipi]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Arac_Yakit_Tipi](
	[Yakit_id] [int] IDENTITY(1,1) NOT NULL,
	[Yakit_turu] [nvarchar](30) COLLATE Turkish_CI_AS NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Yakit_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Musteri]    Script Date: 21.12.2026 15:42:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Musteri](
	[Musteri_id] [int] IDENTITY(1,1) NOT NULL,
	[Musteri_Ad_Soyad] [nvarchar](100) COLLATE Turkish_CI_AS NOT NULL,
	[Musteri_Telefon] [nvarchar](20) COLLATE Turkish_CI_AS NULL,
 CONSTRAINT [PK_Musteri] PRIMARY KEY CLUSTERED 
(
	[Musteri_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [IX_Musteri_AdSoyad]    Script Date: 21.12.2026 15:42:55 ******/
CREATE NONCLUSTERED INDEX [IX_Musteri_AdSoyad] ON [dbo].[Musteri]
(
	[Musteri_Ad_Soyad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Randevular]    Script Date: 21.12.2026 15:42:56 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Randevular](
	[Randevu_id] [int] IDENTITY(1,1) NOT NULL,
	[Musteri_id] [int] NOT NULL,
	[Satis_id] [int] NOT NULL,
	[Randevu_Tarihi] [date] NOT NULL,
	[Randevu_Durumu] [nvarchar](30) COLLATE Turkish_CI_AS NOT NULL,
	[Aciklama] [nvarchar](200) COLLATE Turkish_CI_AS NOT NULL,
	[Randevu_Alan_Kisi] [nvarchar](100) COLLATE Turkish_CI_AS NULL,
 CONSTRAINT [PK_Randevular] PRIMARY KEY CLUSTERED 
(
	[Randevu_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Index [IX_Randevular_Musteri_Tarih]    Script Date: 21.12.2026 15:42:56 ******/
CREATE NONCLUSTERED INDEX [IX_Randevular_Musteri_Tarih] ON [dbo].[Randevular]
(
	[Musteri_id] ASC,
	[Randevu_Tarihi] ASC
)
INCLUDE([Satis_id],[Randevu_Durumu]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Randevular_Satis]    Script Date: 21.12.2026 15:42:56 ******/
CREATE NONCLUSTERED INDEX [IX_Randevular_Satis] ON [dbo].[Randevular]
(
	[Satis_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Randevular]  WITH CHECK ADD  CONSTRAINT [FK_Randevular_Arac_Satis] FOREIGN KEY([Satis_id])
REFERENCES [dbo].[Arac_Satis] ([Satis_id])
GO
ALTER TABLE [dbo].[Randevular] CHECK CONSTRAINT [FK_Randevular_Arac_Satis]
GO
ALTER TABLE [dbo].[Randevular]  WITH CHECK ADD  CONSTRAINT [FK_Randevular_Musteri] FOREIGN KEY([Musteri_id])
REFERENCES [dbo].[Musteri] ([Musteri_id])
GO
ALTER TABLE [dbo].[Randevular] CHECK CONSTRAINT [FK_Randevular_Musteri]
GO
/****** Object:  Table [dbo].[Subeler]    Script Date: 21.12.2026 15:42:56 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Subeler](
	[Sube_id] [int] IDENTITY(1,1) NOT NULL,
	[Sube_adi] [nvarchar](60) COLLATE Turkish_CI_AS NOT NULL,
	[Sube_iletisim] [nvarchar](60) COLLATE Turkish_CI_AS NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Sube_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
/****** Object:  Table [dbo].[Takas_Teklifleri]    Script Date: 21.12.2026 15:42:56 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Takas_Teklifleri](
	[Takas_ID] [int] IDENTITY(1,1) NOT NULL,
	[Takas_Istenen_Arac_ID] [int] NOT NULL,
	[Musteri_id] [int] NULL,
	[Musteri_Ad_Soyad] [nvarchar](120) COLLATE Turkish_CI_AS NOT NULL,
	[Musteri_Telefon] [nvarchar](20) COLLATE Turkish_CI_AS NOT NULL,
	[Musteri_Arac_Bilgisi] [nvarchar](150) COLLATE Turkish_CI_AS NOT NULL,
	[Musteri_Arac_Yil] [int] NOT NULL,
	[Musteri_Arac_KM] [int] NOT NULL,
	[Teklif_Turu] [nvarchar](20) COLLATE Turkish_CI_AS NOT NULL,
	[Uste_Verilen_Fiyat] [decimal](12, 0) NOT NULL,
	[Teklif_Durumu] [nvarchar](30) COLLATE Turkish_CI_AS NOT NULL,
	[Teklif_Tarihi] [date] NOT NULL,
	[Aciklama] [nvarchar](250) COLLATE Turkish_CI_AS NULL,
PRIMARY KEY CLUSTERED 
(
	[Takas_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]

GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [IX_Takas_Teklifleri_Arac_Teklif]    Script Date: 21.12.2026 15:42:56 ******/
CREATE NONCLUSTERED INDEX [IX_Takas_Teklifleri_Arac_Teklif] ON [dbo].[Takas_Teklifleri]
(
	[Takas_Istenen_Arac_ID] ASC,
	[Teklif_Turu] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [IX_Takas_Teklifleri_Durum_Arac]    Script Date: 21.12.2026 15:42:56 ******/
CREATE NONCLUSTERED INDEX [IX_Takas_Teklifleri_Durum_Arac] ON [dbo].[Takas_Teklifleri]
(
	[Teklif_Durumu] ASC,
	[Takas_Istenen_Arac_ID] ASC
)
INCLUDE([Teklif_Turu],[Uste_Verilen_Fiyat]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Takas_Teklifleri] ADD  DEFAULT ((0)) FOR [Uste_Verilen_Fiyat]
GO
ALTER TABLE [dbo].[Takas_Teklifleri] ADD  DEFAULT (N'Beklemede') FOR [Teklif_Durumu]
GO
ALTER TABLE [dbo].[Takas_Teklifleri] ADD  DEFAULT (CONVERT([date],getdate())) FOR [Teklif_Tarihi]
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD  CONSTRAINT [FK_Takas_Istenen_Arac] FOREIGN KEY([Takas_Istenen_Arac_ID])
REFERENCES [dbo].[Arac_Satis] ([Satis_id])
GO
ALTER TABLE [dbo].[Takas_Teklifleri] CHECK CONSTRAINT [FK_Takas_Istenen_Arac]
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD  CONSTRAINT [FK_Takas_Musteri] FOREIGN KEY([Musteri_id])
REFERENCES [dbo].[Musteri] ([Musteri_id])
GO
ALTER TABLE [dbo].[Takas_Teklifleri] CHECK CONSTRAINT [FK_Takas_Musteri]
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD CHECK  (([Musteri_Arac_Yil]>=(1990) AND [Musteri_Arac_Yil]<=(2027)))
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD CHECK  (([Musteri_Arac_KM]>=(0)))
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD CHECK  (([Teklif_Turu]=N'Üste Para' OR [Teklif_Turu]=N'Kafa Kafaya'))
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD CHECK  (([Uste_Verilen_Fiyat]>=(0)))
GO
ALTER TABLE [dbo].[Takas_Teklifleri]  WITH CHECK ADD  CONSTRAINT [CK_Takas_Fiyat_Tutarliligi] CHECK  (([Teklif_Turu]=N'Kafa Kafaya' AND [Uste_Verilen_Fiyat]=(0) OR [Teklif_Turu]=N'Üste Para' AND [Uste_Verilen_Fiyat]>(0)))
GO
ALTER TABLE [dbo].[Takas_Teklifleri] CHECK CONSTRAINT [CK_Takas_Fiyat_Tutarliligi]
GO
/****** Object:  View [dbo].[VW_Arac_Detay_Katalog]    Script Date: 21.12.2026 15:43:03 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[VW_Arac_Detay_Katalog]
AS
SELECT
    s.[Satis_id],
    mk.[MarkaAdi],
    s.[Arac_Model],
    s.[Arac_Yil],
    s.[Arac_Kilometre],
    s.[Arac_Beygir],
    s.[Arac_Motor_Hacim_Cc],
    v.[Vites_tipi],
    y.[Yakit_turu],
    k.[Karoseri_tip],
    h.[Agir_Hasar_Kaydi] AS [Hasar_Durumu],
    h.[Hasar_Aciklamasi],
    h.[Tramer_Tutari],
    mn.[mensei],
    t.[Takas],
    km.[Kimden],
    rn.[Arac_Renk],
    ck.[Arac_cekis],
    dr.[Arac_Durum],
    sb.[Sube_adi],
    s.[Arac_Fiyat],
    s.[Randevulu]
FROM [dbo].[Arac_Satis] AS s
INNER JOIN [dbo].[Arac_Marka] AS mk ON s.[Arac_Marka] = mk.[Marka_id]
INNER JOIN [dbo].[Arac_Vites] AS v ON s.[Arac_Vites] = v.[Vites_id]
INNER JOIN [dbo].[Arac_Yakit_Tipi] AS y ON s.[Arac_Yakit] = y.[Yakit_id]
INNER JOIN [dbo].[Arac_Karoseri] AS k ON s.[Arac_Karoseri] = k.[Karoseri_id]
INNER JOIN [dbo].[Arac_Hasar] AS h ON s.[Hasar_Kaydi] = h.[Hasar_id]
INNER JOIN [dbo].[Arac_Mensei] AS mn ON s.[Arac_Mensei] = mn.[mensei_id]
INNER JOIN [dbo].[Arac_Takas] AS t ON s.[Arac_Takas] = t.[Takas_id]
INNER JOIN [dbo].[Arac_Kimden] AS km ON s.[Arac_Kimden] = km.[Kimden_id]
INNER JOIN [dbo].[Arac_Renk] AS rn ON s.[Arac_Renk] = rn.[Renk_id]
INNER JOIN [dbo].[Arac_Cekis_Tipi] AS ck ON s.[Arac_Cekis] = ck.[cekis_id]
INNER JOIN [dbo].[Arac_Durum] AS dr ON s.[Arac_Durum] = dr.[Durum_id]
INNER JOIN [dbo].[Subeler] AS sb ON s.[Arac_konumu] = sb.[Sube_id];

GO
/****** Object:  View [dbo].[vw_Arac_Hareket_Ozet]    Script Date: 21.12.2026 15:43:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW dbo.vw_Arac_Hareket_Ozet
AS
-- ALIM / EKLENEN ARACLAR (ilan ekleme = alim kabul)
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    N'Alim / Ilan Eklendi' AS Islem_Turu,
    l.Satis_id,
    ISNULL(p.Plaka_No, N'-') AS Plaka,
    ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, l.Arac_Model) AS Arac_Bilgisi,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    ISNULL(d.Arac_Durum, N'-') AS Durum,
    ISNULL(k.Kimden, N'-') AS Kimden,
    ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
OUTER APPLY (
    SELECT TOP 1 x.Agir_Hasar_Kaydi, x.Hasar_Aciklamasi, x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END, x.Hasar_id DESC
) h
WHERE l.Islem_Tipi = N'INSERT'

UNION ALL

-- SATILAN / GUNCELLEMEDE SATILDI DURUMUNA GECENLER
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    CASE WHEN d.Durum_id = 4 OR l.Randevulu LIKE N'%Sat%ld%' OR l.Aciklama LIKE N'%Sat%ld%' THEN N'Satis' ELSE N'Guncelleme' END AS Islem_Turu,
    l.Satis_id,
    ISNULL(p.Plaka_No, N'-') AS Plaka,
    ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, l.Arac_Model) AS Arac_Bilgisi,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    ISNULL(d.Arac_Durum, N'-') AS Durum,
    ISNULL(k.Kimden, N'-') AS Kimden,
    ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = l.Satis_id
LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
OUTER APPLY (
    SELECT TOP 1 x.Agir_Hasar_Kaydi, x.Hasar_Aciklamasi, x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END, x.Hasar_id DESC
) h
WHERE l.Islem_Tipi = N'UPDATE'
  AND (d.Durum_id = 4 OR l.Randevulu LIKE N'%Sat%ld%' OR l.Aciklama LIKE N'%Sat%ld%' OR l.Aciklama LIKE N'%sat%')

UNION ALL

-- SATIS (manuel satildi islemi)
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    N'Satis (Ilan Kaldirildi)' AS Islem_Turu,
    TRY_CONVERT(int,
        REPLACE(
            REPLACE(
                RIGHT(l.Aciklama, CHARINDEX('=', REVERSE(l.Aciklama) + '=') ),
                ')',''
            ),'=',''
        )
    ) AS Satis_id,
    N'-' AS Plaka,
    ISNULL(l.Arac_Model, N'-') AS Arac_Bilgisi,
    NULL AS Yil,
    NULL AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    N'Satildi' AS Durum,
    N'-' AS Kimden,
    N'-' AS Agir_Hasar_Kaydi,
    N'-' AS Hasar_Aciklamasi,
    0 AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
WHERE l.Islem_Tipi = N'SATIS'

UNION ALL

-- SILINEN / KAYITTAN DUSEN (manuel satisla gelen DELETE kaydini gizle)
SELECT
    CAST(l.Islem_Tarihi AS datetime) AS Islem_Tarihi,
    N'Silme / Kayit Dusme' AS Islem_Turu,
    l.Satis_id,
    N'-' AS Plaka,
    ISNULL(l.Arac_Model, N'-') AS Arac_Bilgisi,
    NULL AS Yil,
    NULL AS Kilometre,
    CAST(l.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    N'-' AS Durum,
    N'-' AS Kimden,
    N'-' AS Agir_Hasar_Kaydi,
    N'-' AS Hasar_Aciklamasi,
    0 AS Tramer_Tutari,
    N'-' AS Yerine_Gelen_Arac,
    ISNULL(l.Aciklama, N'') AS Aciklama
FROM dbo.Arac_Satis_Log l
WHERE l.Islem_Tipi = N'DELETE'
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.Arac_Satis_Log s2
      WHERE s2.Islem_Tipi = N'SATIS'
        AND s2.Aciklama LIKE N'%Eski Satis_id=%'
        AND l.Aciklama LIKE N'%Eski Satis_id=%'
        AND RIGHT(l.Aciklama, 20) = RIGHT(s2.Aciklama, 20)
  )

UNION ALL

-- TAKAS TEKLIFLERI
SELECT
    CAST(tt.Teklif_Tarihi AS datetime) AS Islem_Tarihi,
    CASE 
        WHEN tt.Teklif_Durumu = N'Onaylandi' THEN N'Takas (Onaylandi)'
        WHEN tt.Teklif_Durumu = N'Reddedildi' THEN N'Takas (Reddedildi)'
        ELSE N'Takas (Beklemede)' END AS Islem_Turu,
    tt.Takas_Istenen_Arac_ID AS Satis_id,
    ISNULL(p.Plaka_No, N'-') AS Plaka,
    ISNULL(m.MarkaAdi, N'') + N' ' + ISNULL(s.Arac_Model, N'') AS Arac_Bilgisi,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
    ISNULL(d.Arac_Durum, N'-') AS Durum,
    ISNULL(k.Kimden, N'-') AS Kimden,
    ISNULL(h.Agir_Hasar_Kaydi, N'-') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari,0) AS Tramer_Tutari,
    ISNULL(tt.Musteri_Arac_Bilgisi, N'-') + 
        CASE WHEN tt.Musteri_Arac_KM IS NULL THEN N'' ELSE N' (' + CAST(tt.Musteri_Arac_KM AS nvarchar(20)) + N' KM)' END
        AS Yerine_Gelen_Arac,
    ISNULL(tt.Musteri_Ad_Soyad, N'') + N' | ' + ISNULL(tt.Teklif_Durumu, N'') AS Aciklama
FROM dbo.Takas_Teklifleri tt
LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = tt.Takas_Istenen_Arac_ID
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
OUTER APPLY (
    SELECT TOP 1 x.Agir_Hasar_Kaydi, x.Hasar_Aciklamasi, x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END, x.Hasar_id DESC
) h;

GO
/****** Object:  View [dbo].[vw_Arac_Satis_Detay]    Script Date: 21.12.2026 15:43:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   VIEW dbo.vw_Arac_Satis_Detay
AS
SELECT
    s.Satis_id,
    m.MarkaAdi AS Marka,
    s.Arac_Model AS Model,
    s.Arac_Yil AS Yil,
    s.Arac_Kilometre AS Kilometre,
    s.Arac_Fiyat AS Fiyat,
    s.Arac_Beygir AS Beygir,
    s.Arac_Motor_Hacim_Cc AS Motor_Cc,
    ISNULL(h.Agir_Hasar_Kaydi, N'Hayır') AS Agir_Hasar_Kaydi,
    ISNULL(h.Hasar_Aciklamasi, N'Belirtilmemiş') AS Hasar_Aciklamasi,
    ISNULL(h.Tramer_Tutari, 0) AS Tramer_Tutari,
    s.Randevulu,
    p.Plaka_No
FROM dbo.Arac_Satis s
LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
OUTER APPLY (
    SELECT TOP 1
        x.Agir_Hasar_Kaydi,
        x.Hasar_Aciklamasi,
        x.Tramer_Tutari
    FROM dbo.Arac_Hasar x
    WHERE x.Satis_id = s.Satis_id OR x.Hasar_id = s.Hasar_Kaydi
    ORDER BY
        CASE WHEN x.Satis_id = s.Satis_id THEN 0 ELSE 1 END,
        x.Hasar_id DESC
) h;

GO
/****** Object:  View [dbo].[VW_En_Cok_Randevu_Alan_Musteriler]    Script Date: 21.12.2026 15:43:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[VW_En_Cok_Randevu_Alan_Musteriler]
AS
SELECT
    m.[Musteri_id],
    m.[Musteri_Ad_Soyad],
    m.[Musteri_Telefon],
    COUNT(r.[Randevu_id]) AS [Toplam_Randevu],
    ISNULL(SUM(s.[Arac_Fiyat]), 0) AS [Ilgilenilen_Toplam_Tutar]
FROM [dbo].[Musteri] AS m
LEFT JOIN [dbo].[Randevular] AS r ON m.[Musteri_id] = r.[Musteri_id]
LEFT JOIN [dbo].[Arac_Satis] AS s ON r.[Satis_id] = s.[Satis_id]
GROUP BY m.[Musteri_id], m.[Musteri_Ad_Soyad], m.[Musteri_Telefon];

GO
/****** Object:  View [dbo].[VW_En_Pahali_Araclar]    Script Date: 21.12.2026 15:43:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[VW_En_Pahali_Araclar]
AS
SELECT TOP (100) PERCENT
    s.[Satis_id],
    mk.[MarkaAdi],
    s.[Arac_Model],
    s.[Arac_Yil],
    s.[Arac_Kilometre],
    v.[Vites_tipi],
    y.[Yakit_turu],
    k.[Karoseri_tip],
    sb.[Sube_adi],
    d.[Arac_Durum],
    s.[Arac_Fiyat]
FROM [dbo].[Arac_Satis] AS s
INNER JOIN [dbo].[Arac_Marka] AS mk ON s.[Arac_Marka] = mk.[Marka_id]
INNER JOIN [dbo].[Arac_Vites] AS v ON s.[Arac_Vites] = v.[Vites_id]
INNER JOIN [dbo].[Arac_Yakit_Tipi] AS y ON s.[Arac_Yakit] = y.[Yakit_id]
INNER JOIN [dbo].[Arac_Karoseri] AS k ON s.[Arac_Karoseri] = k.[Karoseri_id]
INNER JOIN [dbo].[Subeler] AS sb ON s.[Arac_konumu] = sb.[Sube_id]
INNER JOIN [dbo].[Arac_Durum] AS d ON s.[Arac_Durum] = d.[Durum_id]
ORDER BY s.[Arac_Fiyat] DESC;

GO
/****** Object:  View [dbo].[VW_Sube_Satis_Ozeti]    Script Date: 21.12.2026 15:43:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW [dbo].[VW_Sube_Satis_Ozeti]
AS
SELECT
    sb.[Sube_id],
    sb.[Sube_adi],
    sb.[Sube_iletisim],
    COUNT(s.[Satis_id]) AS [Arac_Sayisi],
    ISNULL(SUM(s.[Arac_Fiyat]), 0) AS [Toplam_Portfoy_Degeri],
    ISNULL(AVG(s.[Arac_Fiyat]), 0) AS [Ortalama_Arac_Fiyati]
FROM [dbo].[Subeler] AS sb
LEFT JOIN [dbo].[Arac_Satis] AS s ON sb.[Sube_id] = s.[Arac_konumu]
GROUP BY sb.[Sube_id], sb.[Sube_adi], sb.[Sube_iletisim];

GO
/****** Object:  View [dbo].[VW_Takas_Teklifleri_Detay]    Script Date: 21.12.2026 15:43:04 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   VIEW dbo.VW_Takas_Teklifleri_Detay
AS
SELECT 
    t.Takas_ID,
    t.Takas_Istenen_Arac_ID,
    ISNULL(m.MarkaAdi, N'') + N' ' + a.Arac_Model AS Takas_Istenen_Arac,
    a.Arac_Fiyat AS Ilan_Fiyati,
    t.Musteri_Ad_Soyad,
    t.Musteri_Telefon,
    t.Musteri_Arac_Bilgisi,
    t.Musteri_Arac_Yil,
    t.Musteri_Arac_KM,
    t.Teklif_Turu,
    t.Uste_Verilen_Fiyat,
    CASE 
        WHEN t.Teklif_Turu = N'Kafa Kafaya' THEN N'Kafa Kafaya'
        ELSE N'Üste +' + CAST(CAST(t.Uste_Verilen_Fiyat AS BIGINT) AS NVARCHAR(20)) + N' TL'
    END AS Fiyat_Teklifi_Ozeti,
    t.Teklif_Durumu,
    t.Teklif_Tarihi,
    t.Aciklama
FROM dbo.Takas_Teklifleri t
INNER JOIN dbo.Arac_Satis a ON t.Takas_Istenen_Arac_ID = a.Satis_id
LEFT JOIN dbo.Arac_Marka m ON a.Arac_Marka = m.Marka_id;

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Delete]
    @cekis_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Cekis_Tipi] WHERE [cekis_id] = @cekis_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Insert]
    @Arac_cekis nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Cekis_Tipi] ([Arac_cekis]) VALUES (@Arac_cekis); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ============================================================================
   6. TUM TABLOLAR ICIN 4'LU CRUD STORED PROCEDURE'LER (15 TABLO x 4 = 60 SP)
   ============================================================================ */
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Select]
AS BEGIN SET NOCOUNT ON; SELECT [cekis_id], [Arac_cekis] FROM [dbo].[Arac_Cekis_Tipi] ORDER BY [Arac_cekis]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Update]
    @cekis_id int, @Arac_cekis nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Cekis_Tipi] SET [Arac_cekis] = @Arac_cekis WHERE [cekis_id] = @cekis_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Delete]
    @Durum_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Durum] WHERE [Durum_id] = @Durum_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Insert]
    @Arac_Durum nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Durum] ([Arac_Durum]) VALUES (@Arac_Durum); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Durum_id], [Arac_Durum] FROM [dbo].[Arac_Durum] ORDER BY [Arac_Durum]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Update]
    @Durum_id int, @Arac_Durum nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Durum] SET [Arac_Durum] = @Arac_Durum WHERE [Durum_id] = @Durum_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hareket_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Hareket_Select
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Arac_Hareket_Ozet
    ORDER BY Islem_Tarihi DESC, Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Hasar_Delete]
    @Hasar_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Hasar] WHERE [Hasar_id] = @Hasar_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_GetBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Hasar_GetBySatisId
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 Hasar_id FROM dbo.Arac_Hasar WHERE Satis_id=@Satis_id ORDER BY Hasar_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Hasar_Insert]
    @Satis_id int = NULL,
    @Arac_Marka nvarchar(100) = N'Belirtilmemiş',
    @Arac_Model nvarchar(100) = N'Belirtilmemiş',
    @Agir_Hasar_Kaydi nvarchar(5) = N'Hayır',
    @Hasar_Aciklamasi nvarchar(500) = N'Hatasız boyasız',
    @Tramer_Tutari decimal(12, 0) = 0
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO [dbo].[Arac_Hasar]
    (
        [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi],
        [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]
    )
    VALUES
    (
        @Satis_id, @Arac_Marka, @Arac_Model, @Agir_Hasar_Kaydi,
        @Hasar_Aciklamasi, @Tramer_Tutari, GETDATE()
    );
    SELECT SCOPE_IDENTITY() AS NewId;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Hasar_Select]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        [Hasar_id],
        [Satis_id],
        [Arac_Marka],
        [Arac_Model],
        [Agir_Hasar_Kaydi],
        [Hasar_Aciklamasi],
        [Tramer_Tutari],
        [Kayit_Tarihi]
    FROM [dbo].[Arac_Hasar]
    ORDER BY [Hasar_id] DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Hasar_SelectBySatisId]
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 *
    FROM dbo.Arac_Hasar
    WHERE Satis_id = @Satis_id
    ORDER BY Hasar_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectDetayListe]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Hasar_SelectDetayListe
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        s.Satis_id,
        ISNULL(m.MarkaAdi, N'-') AS Marka,
        s.Arac_Model AS Model,
        s.Arac_Yil AS Yil,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Fiyat AS Fiyat,
        h.Hasar_id,
        ISNULL(h.Agir_Hasar_Kaydi, N'Kay' + NCHAR(253) + N't Yok') AS Agir_Hasar_Kaydi,
        ISNULL(h.Tramer_Tutari, 0) AS Tramer_Tutari,
        ISNULL(h.Hasar_Aciklamasi, N'Eksper kayd' + NCHAR(253) + N' girilmemi' + NCHAR(351)) AS Hasar_Aciklamasi
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
    OUTER APPLY (
        SELECT TOP 1 x.* FROM dbo.Arac_Hasar x WHERE x.Satis_id = s.Satis_id ORDER BY x.Hasar_id DESC
    ) h
    ORDER BY s.Satis_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectListe]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Hasar_SelectListe
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        s.Satis_id,
        ISNULL(m.MarkaAdi, N'-') AS Marka,
        s.Arac_Model AS Model,
        s.Arac_Yil AS Yil,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Fiyat AS Fiyat,
        h.Hasar_id,
        ISNULL(h.Agir_Hasar_Kaydi, N'Kayıt Yok') AS Agir_Hasar_Kaydi,
        ISNULL(h.Tramer_Tutari, 0) AS Tramer_Tutari,
        ISNULL(h.Hasar_Aciklamasi, N'Eksper kaydı girilmemiş') AS Hasar_Aciklamasi
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
    LEFT JOIN dbo.Arac_Hasar h ON h.Satis_id = s.Satis_id
    ORDER BY s.Satis_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectSorguBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Hasar_SelectSorguBySatisId @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1
        s.Satis_id, s.Arac_Kilometre,
        ISNULL(h.Arac_Marka, m.MarkaAdi) AS Marka,
        ISNULL(h.Arac_Model, s.Arac_Model) AS Model,
        h.Hasar_id, h.Agir_Hasar_Kaydi, h.Tramer_Tutari, h.Hasar_Aciklamasi
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
    LEFT JOIN dbo.Arac_Hasar h ON h.Satis_id = s.Satis_id
    WHERE s.Satis_id = @Satis_id
    ORDER BY h.Hasar_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Hasar_Update]
    @Hasar_id int,
    @Satis_id int = NULL,
    @Arac_Marka nvarchar(100),
    @Arac_Model nvarchar(100),
    @Agir_Hasar_Kaydi nvarchar(5),
    @Hasar_Aciklamasi nvarchar(500),
    @Tramer_Tutari decimal(12, 0)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE [dbo].[Arac_Hasar]
    SET
        [Satis_id] = @Satis_id,
        [Arac_Marka] = @Arac_Marka,
        [Arac_Model] = @Arac_Model,
        [Agir_Hasar_Kaydi] = @Agir_Hasar_Kaydi,
        [Hasar_Aciklamasi] = @Hasar_Aciklamasi,
        [Tramer_Tutari] = @Tramer_Tutari
    WHERE [Hasar_id] = @Hasar_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_UpsertManuel]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Hasar_UpsertManuel
    @Hasar_id INT = NULL,
    @Satis_id INT,
    @Arac_Marka NVARCHAR(200),
    @Arac_Model NVARCHAR(200),
    @Agir_Hasar_Kaydi NVARCHAR(40),
    @Hasar_Aciklamasi NVARCHAR(1000),
    @Tramer_Tutari DECIMAL(12,0)
AS
BEGIN
    SET NOCOUNT ON;
    IF @Hasar_id IS NOT NULL AND EXISTS (SELECT 1 FROM dbo.Arac_Hasar WHERE Hasar_id=@Hasar_id)
    BEGIN
        UPDATE dbo.Arac_Hasar
        SET Satis_id=@Satis_id, Arac_Marka=@Arac_Marka, Arac_Model=@Arac_Model,
            Agir_Hasar_Kaydi=@Agir_Hasar_Kaydi, Hasar_Aciklamasi=@Hasar_Aciklamasi, Tramer_Tutari=@Tramer_Tutari
        WHERE Hasar_id=@Hasar_id;
        SELECT @Hasar_id AS Hasar_id;
    END
    ELSE
    BEGIN
        INSERT INTO dbo.Arac_Hasar (Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari, Kayit_Tarihi)
        VALUES (@Satis_id, @Arac_Marka, @Arac_Model, @Agir_Hasar_Kaydi, @Hasar_Aciklamasi, @Tramer_Tutari, GETDATE());
        DECLARE @NewId INT = CAST(SCOPE_IDENTITY() AS INT);
        UPDATE dbo.Arac_Satis SET Hasar_Kaydi=@NewId WHERE Satis_id=@Satis_id;
        SELECT @NewId AS Hasar_id;
    END
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_UpsertSifirKm]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Hasar_UpsertSifirKm
    @Satis_id INT,
    @Arac_Marka NVARCHAR(200),
    @Arac_Model NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MevcutId INT;
    SELECT TOP 1 @MevcutId = Hasar_id
    FROM dbo.Arac_Hasar
    WHERE Satis_id = @Satis_id
    ORDER BY Hasar_id DESC;

    IF @MevcutId IS NOT NULL
    BEGIN
        UPDATE dbo.Arac_Hasar
        SET Arac_Marka = @Arac_Marka,
            Arac_Model = @Arac_Model,
            Agir_Hasar_Kaydi = N'Hayır',
            Hasar_Aciklamasi = N'Hatasız',
            Tramer_Tutari = 0
        WHERE Hasar_id = @MevcutId;
    END
    ELSE
    BEGIN
        INSERT INTO dbo.Arac_Hasar
            (Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari, Kayit_Tarihi)
        VALUES
            (@Satis_id, @Arac_Marka, @Arac_Model, N'Hayır', N'Hatasız', 0, GETDATE());
        SET @MevcutId = CAST(SCOPE_IDENTITY() AS INT);
    END

    UPDATE dbo.Arac_Satis SET Hasar_Kaydi = @MevcutId WHERE Satis_id = @Satis_id;
    SELECT @MevcutId AS Hasar_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Delete]
    @Karoseri_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Karoseri] WHERE [Karoseri_id] = @Karoseri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Insert]
    @Karoseri_tip nvarchar(40)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_tip]) VALUES (@Karoseri_tip); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Karoseri_id], [Karoseri_tip] FROM [dbo].[Arac_Karoseri] ORDER BY [Karoseri_tip]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Update]
    @Karoseri_id int, @Karoseri_tip nvarchar(40)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Karoseri] SET [Karoseri_tip] = @Karoseri_tip WHERE [Karoseri_id] = @Karoseri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Delete]
    @Kimden_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Kimden] WHERE [Kimden_id] = @Kimden_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Insert]
    @Kimden nvarchar(30)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Kimden] ([Kimden]) VALUES (@Kimden); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Kimden_id], [Kimden] FROM [dbo].[Arac_Kimden] ORDER BY [Kimden]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Update]
    @Kimden_id int, @Kimden nvarchar(30)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Kimden] SET [Kimden] = @Kimden WHERE [Kimden_id] = @Kimden_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Delete]
    @Marka_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Marka] WHERE [Marka_id] = @Marka_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Insert]
    @MarkaAdi nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Marka] ([MarkaAdi]) VALUES (@MarkaAdi); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Marka_id], [MarkaAdi] FROM [dbo].[Arac_Marka] ORDER BY [MarkaAdi]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Update]
    @Marka_id int, @MarkaAdi nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Marka] SET [MarkaAdi] = @MarkaAdi WHERE [Marka_id] = @Marka_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Delete]
    @mensei_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Mensei] WHERE [mensei_id] = @mensei_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Insert]
    @mensei nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Mensei] ([mensei]) VALUES (@mensei); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Select]
AS BEGIN SET NOCOUNT ON; SELECT [mensei_id], [mensei] FROM [dbo].[Arac_Mensei] ORDER BY [mensei]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Update]
    @mensei_id int, @mensei nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Mensei] SET [mensei] = @mensei WHERE [mensei_id] = @mensei_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Plaka_Delete
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM dbo.Arac_Plaka WHERE Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Plaka_Insert
    @Satis_id INT,
    @Plaka_No NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET @Plaka_No = NULLIF(LTRIM(RTRIM(UPPER(@Plaka_No))), N'');
    IF @Plaka_No IS NULL RETURN;
    IF EXISTS (SELECT 1 FROM dbo.Arac_Plaka WHERE Satis_id = @Satis_id)
        UPDATE dbo.Arac_Plaka SET Plaka_No = @Plaka_No WHERE Satis_id = @Satis_id;
    ELSE
        INSERT INTO dbo.Arac_Plaka (Satis_id, Plaka_No) VALUES (@Satis_id, @Plaka_No);
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Plaka_Select
AS
BEGIN
    SET NOCOUNT ON;
    SELECT p.Plaka_id, p.Satis_id, p.Plaka_No, p.Kayit_Tarihi
    FROM dbo.Arac_Plaka p
    ORDER BY p.Plaka_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_SelectBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Plaka_SelectBySatisId
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 Plaka_id, Satis_id, Plaka_No, Kayit_Tarihi
    FROM dbo.Arac_Plaka
    WHERE Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Plaka_Update
    @Satis_id INT,
    @Plaka_No NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET @Plaka_No = NULLIF(LTRIM(RTRIM(UPPER(@Plaka_No))), N'');
    IF @Plaka_No IS NULL
    BEGIN
        DELETE FROM dbo.Arac_Plaka WHERE Satis_id = @Satis_id;
        RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.Arac_Plaka WHERE Satis_id = @Satis_id)
        UPDATE dbo.Arac_Plaka SET Plaka_No = @Plaka_No WHERE Satis_id = @Satis_id;
    ELSE
        INSERT INTO dbo.Arac_Plaka (Satis_id, Plaka_No) VALUES (@Satis_id, @Plaka_No);
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Upsert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Plaka_Upsert
    @Satis_id INT,
    @Plaka_No NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.sp_Arac_Plaka_Update @Satis_id = @Satis_id, @Plaka_No = @Plaka_No;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Count]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_Count
AS
BEGIN
    SET NOCOUNT ON;
    SELECT COUNT(*) AS Toplam FROM dbo.Arac_Randevu;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Randevu_Delete]
    @Arac_Randevu_id INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM [dbo].[Arac_Randevu]
    WHERE [Arac_Randevu_id] = @Arac_Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_DeleteById]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Randevu_DeleteById
    @Arac_Randevu_id INT
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Arac_Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_DeleteBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_DeleteBySatisId @Satis_id INT
AS BEGIN SET NOCOUNT ON; DELETE FROM dbo.Arac_Randevu WHERE Satis_id=@Satis_id; END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_GetById]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_GetById
    @Arac_Randevu_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 Satis_id FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Arac_Randevu_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_GetSatisIdById]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Randevu_GetSatisIdById]
    @Arac_Randevu_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 Satis_id FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Arac_Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Randevu_Insert]
    @Satis_id INT,
    @Musteri_id INT,
    @Randevu_id INT = NULL,
    @Arac_Marka NVARCHAR(100) = NULL,
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Yil INT = NULL,
    @Iletisim_No NVARCHAR(50) = NULL,
    @Randevu_Notu NVARCHAR(400) = NULL,
    @Randevu_Tarihi DATETIME = NULL,
    @Musteri_Ad_Soyad NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Randevu_Tarihi IS NULL
        SET @Randevu_Tarihi = GETDATE();

    INSERT INTO [dbo].[Arac_Randevu]
    (
        [Satis_id],
        [Musteri_id],
        [Randevu_id],
        [Arac_Marka],
        [Arac_Model],
        [Arac_Yil],
        [Iletisim_No],
        [Randevu_Notu],
        [Randevu_Tarihi],
        [Musteri_Ad_Soyad]
    )
    VALUES
    (
        @Satis_id,
        @Musteri_id,
        @Randevu_id,
        @Arac_Marka,
        @Arac_Model,
        @Arac_Yil,
        @Iletisim_No,
        @Randevu_Notu,
        @Randevu_Tarihi,
        @Musteri_Ad_Soyad
    );

    SELECT SCOPE_IDENTITY() AS NewId;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_InsertDetay]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Randevu_InsertDetay
    @Satis_id INT,
    @Musteri_id INT,
    @Randevu_id INT = NULL,
    @Arac_Marka NVARCHAR(100) = NULL,
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Yil INT = NULL,
    @Iletisim_No NVARCHAR(50) = NULL,
    @Randevu_Notu NVARCHAR(400) = NULL,
    @Randevu_Tarihi DATETIME = NULL,
    @Musteri_Ad_Soyad NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO dbo.Arac_Randevu
        (Satis_id, Musteri_id, Randevu_id, Arac_Marka, Arac_Model, Arac_Yil, Iletisim_No, Randevu_Notu, Randevu_Tarihi, Musteri_Ad_Soyad)
    VALUES
        (@Satis_id, @Musteri_id, @Randevu_id, @Arac_Marka, @Arac_Model, @Arac_Yil, @Iletisim_No, @Randevu_Notu, ISNULL(@Randevu_Tarihi, GETDATE()), @Musteri_Ad_Soyad);
    SELECT CAST(SCOPE_IDENTITY() AS INT) AS NewId;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* =========================================================
   Arac_Randevu - CRUD Stored Procedures
   ========================================================= */

CREATE   PROCEDURE [dbo].[sp_Arac_Randevu_Select]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [Arac_Randevu_id],
        [Satis_id],
        [Musteri_id],
        [Randevu_id],
        [Arac_Marka],
        [Arac_Model],
        [Arac_Yil],
        [Iletisim_No],
        [Randevu_Notu],
        [Randevu_Tarihi],
        [Musteri_Ad_Soyad]
    FROM [dbo].[Arac_Randevu]
    ORDER BY [Randevu_Tarihi] DESC, [Arac_Randevu_id] DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectAll]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE dbo.sp_Arac_Randevu_SelectAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.Arac_Randevu ORDER BY Arac_Randevu_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectById]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Randevu_SelectById]
    @Arac_Randevu_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 * FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Arac_Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_SelectBySatisId
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 * FROM dbo.Arac_Randevu WHERE Satis_id=@Satis_id ORDER BY Arac_Randevu_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectDetay]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_SelectDetay
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        ar.Arac_Randevu_id AS Arac_Randevu_id,
        ar.Arac_Randevu_id AS Randevu_id,
        ar.Satis_id,
        ISNULL(m.Musteri_Ad_Soyad, ar.Musteri_Ad_Soyad) AS Musteri_Ad_Soyad,
        ISNULL(m.Musteri_Telefon, ar.Iletisim_No) AS Musteri_Telefon,
        ISNULL(mrk.MarkaAdi, ar.Arac_Marka) AS Marka,
        ar.Arac_Marka,
        ISNULL(s.Arac_Model, ar.Arac_Model) AS Model,
        ar.Arac_Model,
        ISNULL(s.Arac_Yil, ar.Arac_Yil) AS Yil,
        ar.Arac_Yil,
        ar.Musteri_id,
        ar.Iletisim_No,
        ar.Randevu_Notu,
        ar.Randevu_Tarihi
    FROM dbo.Arac_Randevu ar
    LEFT JOIN dbo.Musteri m ON m.Musteri_id = ar.Musteri_id
    LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = ar.Satis_id
    LEFT JOIN dbo.Arac_Marka mrk ON mrk.Marka_id = s.Arac_Marka
    ORDER BY ar.Arac_Randevu_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Randevu_Update]
    @Arac_Randevu_id INT,
    @Satis_id INT,
    @Musteri_id INT,
    @Randevu_id INT = NULL,
    @Arac_Marka NVARCHAR(100) = NULL,
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Yil INT = NULL,
    @Iletisim_No NVARCHAR(50) = NULL,
    @Randevu_Notu NVARCHAR(400) = NULL,
    @Randevu_Tarihi DATETIME = NULL,
    @Musteri_Ad_Soyad NVARCHAR(200) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Randevu_Tarihi IS NULL
        SET @Randevu_Tarihi = GETDATE();

    UPDATE [dbo].[Arac_Randevu]
    SET
        [Satis_id] = @Satis_id,
        [Musteri_id] = @Musteri_id,
        [Randevu_id] = @Randevu_id,
        [Arac_Marka] = @Arac_Marka,
        [Arac_Model] = @Arac_Model,
        [Arac_Yil] = @Arac_Yil,
        [Iletisim_No] = @Iletisim_No,
        [Randevu_Notu] = @Randevu_Notu,
        [Randevu_Tarihi] = @Randevu_Tarihi,
        [Musteri_Ad_Soyad] = @Musteri_Ad_Soyad
    WHERE [Arac_Randevu_id] = @Arac_Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_UpdateBySatisId]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_UpdateBySatisId
    @Satis_id INT,
    @Musteri_id INT = NULL,
    @Randevu_Notu NVARCHAR(400) = NULL,
    @Randevu_Tarihi DATETIME = NULL,
    @Musteri_Ad_Soyad NVARCHAR(200) = NULL,
    @Iletisim_No NVARCHAR(50) = NULL,
    @Arac_Marka NVARCHAR(100) = NULL,
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Yil INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Arac_Randevu
    SET Musteri_id = @Musteri_id,
        Randevu_Notu = @Randevu_Notu,
        Randevu_Tarihi = ISNULL(@Randevu_Tarihi, Randevu_Tarihi),
        Musteri_Ad_Soyad = @Musteri_Ad_Soyad,
        Iletisim_No = @Iletisim_No,
        Arac_Marka = @Arac_Marka,
        Arac_Model = @Arac_Model,
        Arac_Yil = @Arac_Yil
    WHERE Satis_id = @Satis_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_UpdateDetay]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_UpdateDetay
    @Arac_Randevu_id INT,
    @Satis_id INT = NULL,
    @Musteri_id INT = NULL,
    @Randevu_Notu NVARCHAR(400) = NULL,
    @Randevu_Tarihi DATETIME = NULL,
    @Musteri_Ad_Soyad NVARCHAR(200) = NULL,
    @Iletisim_No NVARCHAR(50) = NULL,
    @Arac_Marka NVARCHAR(100) = NULL,
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Yil INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Arac_Randevu
    SET Satis_id = ISNULL(@Satis_id, Satis_id),
        Musteri_id = @Musteri_id,
        Randevu_Notu = @Randevu_Notu,
        Randevu_Tarihi = ISNULL(@Randevu_Tarihi, Randevu_Tarihi),
        Musteri_Ad_Soyad = @Musteri_Ad_Soyad,
        Iletisim_No = @Iletisim_No,
        Arac_Marka = @Arac_Marka,
        Arac_Model = @Arac_Model,
        Arac_Yil = @Arac_Yil
    WHERE Arac_Randevu_id = @Arac_Randevu_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_UygunIlanlar]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_UygunIlanlar
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        s.Satis_id,
        m.MarkaAdi AS Arac_Marka,
        s.Arac_Model,
        s.Arac_Yil,
        ISNULL(d.Arac_Durum, N'-') AS Durum,
        ISNULL(s.Randevulu, N'Randevu Yok') AS Randevulu
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    WHERE s.Satis_id IS NOT NULL
      AND (d.Durum_id <> 4 OR d.Durum_id IS NULL)
      AND NOT EXISTS (SELECT 1 FROM dbo.Arac_Randevu ar WHERE ar.Satis_id = s.Satis_id)
    ORDER BY s.Satis_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Delete]
    @Renk_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Renk] WHERE [Renk_id] = @Renk_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Insert]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Insert]
    @Arac_Renk nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Renk] ([Arac_Renk]) VALUES (@Arac_Renk); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Renk_id], [Arac_Renk] FROM [dbo].[Arac_Renk] ORDER BY [Arac_Renk]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Update]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Update]
    @Renk_id int, @Arac_Renk nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Renk] SET [Arac_Renk] = @Arac_Renk WHERE [Renk_id] = @Renk_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Count]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Satis_Count
AS
BEGIN
    SET NOCOUNT ON;
    SELECT COUNT(*) AS Toplam FROM dbo.Arac_Satis;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Delete]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Delete]
    @Satis_id int
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM [dbo].[Arac_Satis] WHERE [Satis_id] = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_DeleteCascade]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_DeleteCascade]
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRAN;

    UPDATE dbo.Arac_Satis SET Hasar_Kaydi = NULL WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Arac_Randevu WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Randevular WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Takas_Teklifleri WHERE Takas_Istenen_Arac_ID = @Satis_id;
    DELETE FROM dbo.Arac_Hasar WHERE Satis_id = @Satis_id;
    DELETE FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id;

    COMMIT;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Detay_Select]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE dbo.sp_Arac_Satis_Detay_Select
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Arac_Satis_Detay;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_GetKilometreById]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Satis_GetKilometreById
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 Arac_Kilometre FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_GetTakasDurumById]    Script Date: 21.12.2026 15:45:05 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Satis_GetTakasDurumById]
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 s.Arac_Takas, t.Takas
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Takas t ON t.Takas_id = s.Arac_Takas
    WHERE s.Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Satis_Insert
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
    INSERT INTO [dbo].[Arac_Satis]
    (
        [Arac_Marka],[Arac_Model],[Arac_Vites],[Arac_Yakit],[Arac_Karoseri],[Hasar_Kaydi],[Arac_konumu],[Arac_Mensei],[Arac_Kilometre],[Arac_Yil],[Arac_Takas],[Arac_Kimden],[Arac_Renk],[Arac_Cekis],[Arac_Durum],[Arac_Fiyat],[Arac_Beygir],[Arac_Motor_Hacim_Cc],[Randevulu]
    )
    VALUES
    (
        @Arac_Marka,@Arac_Model,@Arac_Vites,@Arac_Yakit,@Arac_Karoseri,@Hasar_Kaydi,@Arac_konumu,@Arac_Mensei,@Arac_Kilometre,@Arac_Yil,@Arac_Takas,@Arac_Kimden,@Arac_Renk,@Arac_Cekis,@Arac_Durum,@Arac_Fiyat,@Arac_Beygir,@Arac_Motor_Hacim_Cc,@Randevulu
    );
    DECLARE @NewId INT = CAST(SCOPE_IDENTITY() AS INT);
    EXEC dbo.sp_Arac_Plaka_Upsert @Satis_id = @NewId, @Plaka_No = @Plaka_No;
    SELECT @NewId AS Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Log_Delete]
    @Log_Id INT
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM [dbo].[Arac_Satis_Log]
    WHERE [Log_Id] = @Log_Id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Log_Insert]
    @Satis_id INT = NULL,
    @Islem_Tipi NVARCHAR(20),
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Fiyat DECIMAL(12, 0) = NULL,
    @Randevulu NVARCHAR(400) = NULL,
    @Islem_Tarihi DATETIME = NULL,
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Islem_Tarihi IS NULL
        SET @Islem_Tarihi = GETDATE();

    INSERT INTO [dbo].[Arac_Satis_Log]
    (
        [Satis_id],
        [Islem_Tipi],
        [Arac_Model],
        [Arac_Fiyat],
        [Randevulu],
        [Islem_Tarihi],
        [Aciklama]
    )
    VALUES
    (
        @Satis_id,
        @Islem_Tipi,
        @Arac_Model,
        @Arac_Fiyat,
        @Randevulu,
        @Islem_Tarihi,
        @Aciklama
    );

    SELECT SCOPE_IDENTITY() AS NewId;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


/* =========================================================
   Arac_Satis_Log - CRUD Stored Procedures
   ========================================================= */

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Log_Select]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [Log_Id],
        [Satis_id],
        [Islem_Tipi],
        [Arac_Model],
        [Arac_Fiyat],
        [Randevulu],
        [Islem_Tarihi],
        [Aciklama]
    FROM [dbo].[Arac_Satis_Log]
    ORDER BY [Islem_Tarihi] DESC, [Log_Id] DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Log_Update]
    @Log_Id INT,
    @Satis_id INT = NULL,
    @Islem_Tipi NVARCHAR(20),
    @Arac_Model NVARCHAR(100) = NULL,
    @Arac_Fiyat DECIMAL(12, 0) = NULL,
    @Randevulu NVARCHAR(400) = NULL,
    @Islem_Tarihi DATETIME = NULL,
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF @Islem_Tarihi IS NULL
        SET @Islem_Tarihi = GETDATE();

    UPDATE [dbo].[Arac_Satis_Log]
    SET
        [Satis_id] = @Satis_id,
        [Islem_Tipi] = @Islem_Tipi,
        [Arac_Model] = @Arac_Model,
        [Arac_Fiyat] = @Arac_Fiyat,
        [Randevulu] = @Randevulu,
        [Islem_Tarihi] = @Islem_Tarihi,
        [Aciklama] = @Aciklama
    WHERE [Log_Id] = @Log_Id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_MarkaOzet]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Satis_MarkaOzet
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ISNULL(m.MarkaAdi, N'Belirtilmemis') AS MarkaAdi, COUNT(*) AS Adet
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
    GROUP BY ISNULL(m.MarkaAdi, N'Belirtilmemis')
    ORDER BY Adet DESC, MarkaAdi ASC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SatildiYap]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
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
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_Select]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT *
    FROM [dbo].[VW_Arac_Detay_Katalog]
    ORDER BY [Satis_id] DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectById]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_SelectById]
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 * FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectDetay]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Satis_SelectDetay
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Arac_Satis_Detay;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectDetayById]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Satis_SelectDetayById
    @Satis_id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 * FROM dbo.vw_Arac_Satis_Detay WHERE Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectIlanBasliklari]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_SelectIlanBasliklari]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        a.Satis_id,
        ISNULL(m.MarkaAdi, N'') + N' ' + a.Arac_Model + N' (' + CAST(CAST(a.Arac_Fiyat AS BIGINT) AS NVARCHAR(20)) + N' TL)' AS IlanBaslik,
        a.Arac_Takas
    FROM dbo.Arac_Satis a
    LEFT JOIN dbo.Arac_Marka m ON a.Arac_Marka = m.Marka_id
    ORDER BY a.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectOzet]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_SelectOzet]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT COUNT(*) AS ToplamIlan FROM dbo.Arac_Satis;

    SELECT
        ISNULL(m.MarkaAdi, N'Belirtilmemis') AS MarkaAdi,
        COUNT(*) AS Adet
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
    GROUP BY ISNULL(m.MarkaAdi, N'Belirtilmemis')
    ORDER BY Adet DESC, MarkaAdi ASC;

    SELECT COUNT(*) AS TakasBekleyen
    FROM dbo.Takas_Teklifleri
    WHERE Teklif_Durumu = N'Beklemede';

    SELECT COUNT(DISTINCT h.Satis_id) AS AgirHasarli
    FROM dbo.Arac_Hasar h
    INNER JOIN dbo.Arac_Satis s ON h.Satis_id = s.Satis_id
    WHERE h.Agir_Hasar_Kaydi = N'Evet';
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectRandevusuz]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Satis_SelectRandevusuz
AS
BEGIN
    SET NOCOUNT ON;
    SELECT v.*
    FROM dbo.vw_Arac_Satis_Detay v
    WHERE NOT EXISTS (SELECT 1 FROM dbo.Arac_Randevu ar WHERE ar.Satis_id = v.Satis_id)
    ORDER BY v.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectSifirKm]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Satis_SelectSifirKm
AS
BEGIN
    SET NOCOUNT ON;
    SELECT s.Satis_id, m.MarkaAdi AS Arac_Marka, s.Arac_Model, s.Arac_Yil, s.Arac_Kilometre
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    WHERE s.Arac_Kilometre = 0;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_TumIlanlar_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Satis_TumIlanlar_Select
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        s.Satis_id,
        p.Plaka_No AS Plaka,
        m.MarkaAdi AS Marka,
        s.Arac_Model AS Model,
        s.Arac_Yil AS Yil,
        s.Arac_Kilometre AS Kilometre,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(mn.Mensei, N'') AS Mensei,
        ISNULL(ck.Arac_cekis, N'') AS Cekis,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(sb.Sube_adi, N'') AS Sube,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Cc,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        CAST(ISNULL(hs.Tramer_Tutari,0) AS decimal(18,0)) AS Tramer_Tutari,
        ISNULL(s.Randevulu, N'') AS Randevulu,
        ISNULL(hs.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Cekis_Tipi ck ON ck.Cekis_id = s.Arac_Cekis
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi, h.Hasar_Aciklamasi, h.Tramer_Tutari
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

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

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_UpdateHasarKaydi]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Satis_UpdateHasarKaydi]
    @Satis_id INT,
    @Hasar_Kaydi INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Arac_Satis SET Hasar_Kaydi = @Hasar_Kaydi WHERE Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_UpdateRandevuDurum]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Arac_Satis_UpdateRandevuDurum
    @Satis_id INT,
    @Randevulu NVARCHAR(400)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Arac_Satis SET Randevulu = @Randevulu WHERE Satis_id = @Satis_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Delete]
    @Takas_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Takas] WHERE [Takas_id] = @Takas_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Insert]
    @Takas nvarchar(6)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Takas] ([Takas]) VALUES (@Takas); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Takas_id], [Takas] FROM [dbo].[Arac_Takas] ORDER BY [Takas]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Update]
    @Takas_id int, @Takas nvarchar(6)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Takas] SET [Takas] = @Takas WHERE [Takas_id] = @Takas_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Delete]
    @Vites_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Vites] WHERE [Vites_id] = @Vites_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Insert]
    @Vites_tipi nvarchar(40)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Vites] ([Vites_tipi]) VALUES (@Vites_tipi); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Vites_id], [Vites_tipi] FROM [dbo].[Arac_Vites] ORDER BY [Vites_tipi]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Update]
    @Vites_id int, @Vites_tipi nvarchar(40)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Vites] SET [Vites_tipi] = @Vites_tipi WHERE [Vites_id] = @Vites_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Delete]
    @Yakit_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Yakit_Tipi] WHERE [Yakit_id] = @Yakit_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Insert]
    @Yakit_turu nvarchar(30)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_turu]) VALUES (@Yakit_turu); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Yakit_id], [Yakit_turu] FROM [dbo].[Arac_Yakit_Tipi] ORDER BY [Yakit_turu]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Update]
    @Yakit_id int, @Yakit_turu nvarchar(30)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Yakit_Tipi] SET [Yakit_turu] = @Yakit_turu WHERE [Yakit_id] = @Yakit_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Dashboard_Ozet]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Dashboard_Ozet
AS
BEGIN
    SET NOCOUNT ON;
    SELECT COUNT(*) AS ToplamIlan FROM dbo.Arac_Satis;

    SELECT ISNULL(m.MarkaAdi, N'Belirtilmemi' + NCHAR(351)) AS MarkaAdi, COUNT(*) AS Adet
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
    GROUP BY ISNULL(m.MarkaAdi, N'Belirtilmemi' + NCHAR(351))
    ORDER BY Adet DESC;

    SELECT COUNT(*) AS BekleyenTakas
    FROM dbo.Takas_Teklifleri
    WHERE Teklif_Durumu = N'Beklemede';

    SELECT COUNT(DISTINCT h.Satis_id) AS AgirHasarliArac
    FROM dbo.Arac_Hasar h
    INNER JOIN dbo.Arac_Satis s ON h.Satis_id = s.Satis_id
    WHERE h.Agir_Hasar_Kaydi = N'Evet';
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Kolon_VarMi]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Kolon_VarMi
    @TabloAdi NVARCHAR(128),
    @KolonAdi NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT CASE WHEN COL_LENGTH(N'dbo.' + QUOTENAME(@TabloAdi), @KolonAdi) IS NOT NULL THEN 1 ELSE 0 END AS VarMi;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Lookup_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Lookup_Select
    @TabloAdi sysname
AS
BEGIN
    SET NOCOUNT ON;
    IF @TabloAdi NOT IN (
        N'Arac_Marka', N'Arac_Vites', N'Arac_Yakit_Tipi', N'Arac_Karoseri',
        N'Arac_Hasar', N'Subeler', N'Arac_Mensei', N'Arac_Takas',
        N'Arac_Kimden', N'Arac_Renk', N'Arac_Cekis_Tipi', N'Arac_Durum')
    BEGIN
        RAISERROR('Gecersiz tablo.', 16, 1);
        RETURN;
    END;
    DECLARE @sql nvarchar(max) = N'SELECT * FROM dbo.' + QUOTENAME(@TabloAdi);
    EXEC sp_executesql @sql;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Musteri_Delete]
    @Musteri_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Musteri] WHERE [Musteri_id] = @Musteri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_GetOrCreate]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Musteri_GetOrCreate
    @Musteri_Ad_Soyad NVARCHAR(200),
    @Musteri_Telefon NVARCHAR(40) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id INT;
    SELECT TOP 1 @id = Musteri_id FROM dbo.Musteri WHERE Musteri_Ad_Soyad = @Musteri_Ad_Soyad AND (@Musteri_Telefon IS NULL OR Musteri_Telefon=@Musteri_Telefon) ORDER BY Musteri_id DESC;
    IF @id IS NULL
    BEGIN
        INSERT INTO dbo.Musteri (Musteri_Ad_Soyad, Musteri_Telefon) VALUES (@Musteri_Ad_Soyad, @Musteri_Telefon);
        SET @id = CAST(SCOPE_IDENTITY() AS INT);
    END
    SELECT @id AS Musteri_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Musteri_Insert]
    @Musteri_Ad_Soyad nvarchar(100),
    @Musteri_Telefon nvarchar(20) = NULL
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Musteri] ([Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (@Musteri_Ad_Soyad, @Musteri_Telefon); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Musteri_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon] FROM [dbo].[Musteri] ORDER BY [Musteri_Ad_Soyad]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Tablosu_Bul]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Musteri_Tablosu_Bul
AS
BEGIN
    SET NOCOUNT ON;
    IF OBJECT_ID(N'dbo.Musteri', N'U') IS NOT NULL
        SELECT N'Musteri' AS TabloAdi;
    ELSE IF OBJECT_ID(N'dbo.Musteriler', N'U') IS NOT NULL
        SELECT N'Musteriler' AS TabloAdi;
    ELSE IF OBJECT_ID(N'dbo.musteri', N'U') IS NOT NULL
        SELECT N'musteri' AS TabloAdi;
    ELSE
        SELECT NULL AS TabloAdi;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Musteri_Update]
    @Musteri_id int,
    @Musteri_Ad_Soyad nvarchar(100),
    @Musteri_Telefon nvarchar(20) = NULL
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Musteri] SET [Musteri_Ad_Soyad] = @Musteri_Ad_Soyad, [Musteri_Telefon] = @Musteri_Telefon WHERE [Musteri_id] = @Musteri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Randevular_Delete]
    @Randevu_id int
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM [dbo].[Randevular] WHERE [Randevu_id] = @Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Randevular_GetNextId]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Randevular_GetNextId]
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @cnt INT = (SELECT COUNT(*) FROM dbo.Arac_Randevu);
    ;WITH Ordered AS (
        SELECT Randevu_id, ROW_NUMBER() OVER (ORDER BY Randevu_id) - 1 AS rn, COUNT(*) OVER() AS total_count
        FROM dbo.Randevular
    )
    SELECT TOP 1 Randevu_id FROM Ordered WHERE total_count > 0 AND rn = (@cnt % total_count);
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Randevular_Insert]
    @Musteri_id int,
    @Satis_id int,
    @Randevu_Tarihi date,
    @Randevu_Durumu nvarchar(30),
    @Aciklama nvarchar(200)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @AdSoyad nvarchar(100);
    SELECT @AdSoyad = [Musteri_Ad_Soyad] FROM [dbo].[Musteri] WHERE [Musteri_id] = @Musteri_id;

    INSERT INTO [dbo].[Randevular]
    (
        [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]
    )
    VALUES
    (
        @Musteri_id, @Satis_id, @Randevu_Tarihi, @Randevu_Durumu, @Aciklama, @AdSoyad
    );
    SELECT SCOPE_IDENTITY() AS NewId;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Randevular_Select]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        r.[Randevu_id],
        r.[Musteri_id],
        m.[Musteri_Ad_Soyad],
        m.[Musteri_Telefon],
        r.[Satis_id],
        mk.[MarkaAdi] + N' ' + s.[Arac_Model] + N' (' + CAST(s.[Arac_Yil] AS nvarchar(10)) + N')' AS [Arac_Bilgisi],
        s.[Arac_Fiyat],
        r.[Randevu_Tarihi],
        r.[Randevu_Durumu],
        r.[Aciklama],
        r.[Randevu_Alan_Kisi]
    FROM [dbo].[Randevular] AS r
    INNER JOIN [dbo].[Musteri] AS m ON r.[Musteri_id] = m.[Musteri_id]
    INNER JOIN [dbo].[Arac_Satis] AS s ON r.[Satis_id] = s.[Satis_id]
    INNER JOIN [dbo].[Arac_Marka] AS mk ON s.[Arac_Marka] = mk.[Marka_id]
    ORDER BY r.[Randevu_Tarihi] DESC, r.[Randevu_id] DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Randevular_Update]
    @Randevu_id int,
    @Musteri_id int,
    @Satis_id int,
    @Randevu_Tarihi date,
    @Randevu_Durumu nvarchar(30),
    @Aciklama nvarchar(200)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @AdSoyad nvarchar(100);
    SELECT @AdSoyad = [Musteri_Ad_Soyad] FROM [dbo].[Musteri] WHERE [Musteri_id] = @Musteri_id;

    UPDATE [dbo].[Randevular]
    SET
        [Musteri_id] = @Musteri_id,
        [Satis_id] = @Satis_id,
        [Randevu_Tarihi] = @Randevu_Tarihi,
        [Randevu_Durumu] = @Randevu_Durumu,
        [Aciklama] = @Aciklama,
        [Randevu_Alan_Kisi] = @AdSoyad
    WHERE [Randevu_id] = @Randevu_id;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnCokIlaniOlanArac]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_EnCokIlaniOlanArac
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH X AS (
        SELECT TOP 1 s.Arac_Marka, s.Arac_Model, COUNT(*) AS IlanAdedi
        FROM dbo.Arac_Satis s
        GROUP BY s.Arac_Marka, s.Arac_Model
        ORDER BY COUNT(*) DESC, s.Arac_Marka, s.Arac_Model
    )
    SELECT TOP 1
        x.IlanAdedi,
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu
    FROM X x
    JOIN dbo.Arac_Satis s ON s.Arac_Marka = x.Arac_Marka AND s.Arac_Model = x.Arac_Model
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnCokSatilanArac]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Rapor_EnCokSatilanArac
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH X AS (
        SELECT TOP 1 s.Arac_Marka, s.Arac_Model, COUNT(*) AS SatisAdedi
        FROM dbo.Arac_Satis s
        WHERE s.Arac_Durum = 4
        GROUP BY s.Arac_Marka, s.Arac_Model
        ORDER BY COUNT(*) DESC, s.Arac_Marka, s.Arac_Model
    )
    SELECT TOP 1
        x.SatisAdedi,
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu
    FROM X x
    JOIN dbo.Arac_Satis s ON s.Arac_Marka = x.Arac_Marka AND s.Arac_Model = x.Arac_Model AND s.Arac_Durum = 4
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnCokTakasIstenenArac]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_EnCokTakasIstenenArac
AS
BEGIN
    SET NOCOUNT ON;
    ;WITH X AS (
        SELECT TOP 10 tt.Takas_Istenen_Arac_ID, COUNT(*) AS TakasTalepSayisi
        FROM dbo.Takas_Teklifleri tt
        GROUP BY tt.Takas_Istenen_Arac_ID
        ORDER BY COUNT(*) DESC, tt.Takas_Istenen_Arac_ID DESC
    )
    SELECT
        x.TakasTalepSayisi,
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu
    FROM X x
    JOIN dbo.Arac_Satis s ON s.Satis_id = x.Takas_Istenen_Arac_ID
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY x.TakasTalepSayisi DESC, s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnPahaliArac]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_EnPahaliArac
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu,
        ISNULL(hs.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
        CAST(ISNULL(hs.Tramer_Tutari,0) AS decimal(18,0)) AS Tramer_Tutari
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi, h.Hasar_Aciklamasi, h.Tramer_Tutari
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY s.Arac_Fiyat DESC, s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnUcuzArac]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_EnUcuzArac
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu,
        ISNULL(hs.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
        CAST(ISNULL(hs.Tramer_Tutari,0) AS decimal(18,0)) AS Tramer_Tutari
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi, h.Hasar_Aciklamasi, h.Tramer_Tutari
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY s.Arac_Fiyat ASC, s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_KaroseriModelEnAz]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_KaroseriModelEnAz
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 15
        ISNULL(kr.Karoseri_tip, N'(Bilinmiyor)') AS Karoseri,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        COUNT(*) AS IlanSayisi,
        CAST(AVG(s.Arac_Fiyat) AS decimal(18,0)) AS OrtalamaFiyat
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    GROUP BY kr.Karoseri_tip, m.MarkaAdi, s.Arac_Model
    ORDER BY COUNT(*) ASC, kr.Karoseri_tip, m.MarkaAdi, s.Arac_Model;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_KaroseriModelEnCok]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* Karoseri tipine gore en cok / en az bulunan modeller */
CREATE   PROCEDURE dbo.sp_Rapor_KaroseriModelEnCok
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 15
        ISNULL(kr.Karoseri_tip, N'(Bilinmiyor)') AS Karoseri,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        COUNT(*) AS IlanSayisi,
        CAST(AVG(s.Arac_Fiyat) AS decimal(18,0)) AS OrtalamaFiyat
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    GROUP BY kr.Karoseri_tip, m.MarkaAdi, s.Arac_Model
    ORDER BY COUNT(*) DESC, kr.Karoseri_tip, m.MarkaAdi, s.Arac_Model;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaAzSatan]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_MarkaAzSatan
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        ISNULL(m.MarkaAdi, N'(Bilinmiyor)') AS Marka,
        COUNT(*) AS SatisAdedi,
        CAST(SUM(s.Arac_Fiyat) AS decimal(18,0)) AS ToplamCiro,
        CAST(AVG(s.Arac_Fiyat) AS decimal(18,0)) AS OrtalamaFiyat
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    WHERE s.Arac_Durum = 4
    GROUP BY m.MarkaAdi
    ORDER BY COUNT(*) ASC, SUM(s.Arac_Fiyat) ASC, m.MarkaAdi;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaCokSatan]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* Marka bazli cok satan / az satan */
CREATE   PROCEDURE dbo.sp_Rapor_MarkaCokSatan
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        ISNULL(m.MarkaAdi, N'(Bilinmiyor)') AS Marka,
        COUNT(*) AS SatisAdedi,
        CAST(SUM(s.Arac_Fiyat) AS decimal(18,0)) AS ToplamCiro,
        CAST(AVG(s.Arac_Fiyat) AS decimal(18,0)) AS OrtalamaFiyat
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    WHERE s.Arac_Durum = 4
    GROUP BY m.MarkaAdi
    ORDER BY COUNT(*) DESC, SUM(s.Arac_Fiyat) DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaEnAzBulunan]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Rapor_MarkaEnAzBulunan
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        ISNULL(m.MarkaAdi, N'(Bilinmiyor)') AS Marka,
        COUNT(*) AS IlanSayisi,
        SUM(CASE WHEN d.Arac_Durum = N'Satıldı' THEN 1 ELSE 0 END) AS Satilan,
        SUM(CASE WHEN ISNULL(d.Arac_Durum,'') <> N'Satıldı' THEN 1 ELSE 0 END) AS Stokta
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    GROUP BY m.MarkaAdi
    ORDER BY COUNT(*) ASC, m.MarkaAdi;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaEnCokBulunan]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* Marka bazli en cok / en az bulunan */
CREATE   PROCEDURE dbo.sp_Rapor_MarkaEnCokBulunan
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        ISNULL(m.MarkaAdi, N'(Bilinmiyor)') AS Marka,
        COUNT(*) AS IlanSayisi,
        SUM(CASE WHEN d.Arac_Durum = N'Satıldı' THEN 1 ELSE 0 END) AS Satilan,
        SUM(CASE WHEN ISNULL(d.Arac_Durum,'') <> N'Satıldı' THEN 1 ELSE 0 END) AS Stokta
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    GROUP BY m.MarkaAdi
    ORDER BY COUNT(*) DESC, m.MarkaAdi;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Rapor_TramerTutariEnYuksek]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* Guncellenen: TOP 10 */
CREATE   PROCEDURE dbo.sp_Rapor_TramerTutariEnYuksek
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 10
        CAST(ISNULL(hs.Tramer_Tutari,0) AS decimal(18,0)) AS Tramer_Tutari,
        ISNULL(p.Plaka_No, N'-') AS Plaka,
        ISNULL(m.MarkaAdi, N'') AS Marka,
        s.Arac_Model AS Model,
        ISNULL(v.Vites_tipi, N'') AS Vites,
        ISNULL(y.Yakit_turu, N'') AS Yakit,
        ISNULL(kr.Karoseri_tip, N'') AS Karoseri,
        ISNULL(hs.Agir_Hasar_Kaydi, N'-') AS Hasar_Kaydi,
        ISNULL(hs.Hasar_Aciklamasi, N'-') AS Hasar_Aciklamasi,
        ISNULL(sb.Sube_adi, N'') AS Sube_Konum,
        ISNULL(mn.Mensei, N'') AS Mensei,
        s.Arac_Kilometre AS Kilometre,
        s.Arac_Yil AS Yil,
        ISNULL(tk.Takas, N'') AS Takas,
        ISNULL(k.Kimden, N'') AS Kimden,
        ISNULL(r.Arac_Renk, N'') AS Renk,
        ISNULL(c.Arac_cekis, N'') AS Cekis,
        ISNULL(d.Arac_Durum, N'') AS Durum,
        CAST(s.Arac_Fiyat AS decimal(18,0)) AS Fiyat,
        s.Arac_Beygir AS Beygir,
        s.Arac_Motor_Hacim_Cc AS Motor_Hacim_Cc,
        ISNULL(s.Randevulu, N'') AS Randevulu
    FROM dbo.Arac_Satis s
    LEFT JOIN dbo.Arac_Plaka p ON p.Satis_id = s.Satis_id
    LEFT JOIN dbo.Arac_Marka m ON m.Marka_id = s.Arac_Marka
    LEFT JOIN dbo.Arac_Durum d ON d.Durum_id = s.Arac_Durum
    LEFT JOIN dbo.Arac_Vites v ON v.Vites_id = s.Arac_Vites
    LEFT JOIN dbo.Arac_Yakit_Tipi y ON y.Yakit_id = s.Arac_Yakit
    LEFT JOIN dbo.Arac_Karoseri kr ON kr.Karoseri_id = s.Arac_Karoseri
    LEFT JOIN dbo.Arac_Renk r ON r.Renk_id = s.Arac_Renk
    LEFT JOIN dbo.Subeler sb ON sb.Sube_id = s.Arac_konumu
    LEFT JOIN dbo.Arac_Mensei mn ON mn.Mensei_id = s.Arac_Mensei
    LEFT JOIN dbo.Arac_Takas tk ON tk.Takas_id = s.Arac_Takas
    LEFT JOIN dbo.Arac_Kimden k ON k.Kimden_id = s.Arac_Kimden
    LEFT JOIN dbo.Arac_Cekis_Tipi c ON c.Cekis_id = s.Arac_Cekis
    OUTER APPLY (
        SELECT TOP 1 h.Agir_Hasar_Kaydi, h.Hasar_Aciklamasi, h.Tramer_Tutari
        FROM dbo.Arac_Hasar h
        WHERE h.Satis_id = s.Satis_id OR h.Hasar_id = s.Hasar_Kaydi
        ORDER BY CASE WHEN h.Satis_id = s.Satis_id THEN 0 ELSE 1 END, h.Hasar_id DESC
    ) hs
    ORDER BY ISNULL(hs.Tramer_Tutari,0) DESC, s.Arac_Fiyat DESC, s.Satis_id DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Subeler_Delete]
    @Sube_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Subeler] WHERE [Sube_id] = @Sube_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Subeler_Insert]
    @Sube_adi nvarchar(60),
    @Sube_iletisim nvarchar(60)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Subeler] ([Sube_adi], [Sube_iletisim]) VALUES (@Sube_adi, @Sube_iletisim); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Subeler_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Sube_id], [Sube_adi], [Sube_iletisim] FROM [dbo].[Subeler] ORDER BY [Sube_adi]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Subeler_Update]
    @Sube_id int,
    @Sube_adi nvarchar(60),
    @Sube_iletisim nvarchar(60)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Subeler] SET [Sube_adi] = @Sube_adi, [Sube_iletisim] = @Sube_iletisim WHERE [Sube_id] = @Sube_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Takas_Delete
    @Takas_ID INT
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM dbo.Takas_Teklifleri WHERE Takas_ID = @Takas_ID;
END;

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Takas_Insert
    @Takas_Istenen_Arac_ID INT,
    @Musteri_id INT = NULL,
    @Musteri_Ad_Soyad NVARCHAR(120),
    @Musteri_Telefon NVARCHAR(20),
    @Musteri_Arac_Bilgisi NVARCHAR(150),
    @Musteri_Arac_Yil INT,
    @Musteri_Arac_KM INT,
    @Teklif_Turu NVARCHAR(20),
    @Uste_Verilen_Fiyat DECIMAL(12, 0) = 0,
    @Teklif_Durumu NVARCHAR(30) = N'Beklemede',
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Teklif_Durumu = N'Onayland' + NCHAR(253)
        SET @Teklif_Durumu = N'Onaylandi';
    IF @Teklif_Turu = N'Kafa Kafaya'
        SET @Uste_Verilen_Fiyat = 0;

    INSERT INTO dbo.Takas_Teklifleri
        (Takas_Istenen_Arac_ID, Musteri_id, Musteri_Ad_Soyad, Musteri_Telefon,
         Musteri_Arac_Bilgisi, Musteri_Arac_Yil, Musteri_Arac_KM,
         Teklif_Turu, Uste_Verilen_Fiyat, Teklif_Durumu, Aciklama)
    VALUES
        (@Takas_Istenen_Arac_ID, @Musteri_id, @Musteri_Ad_Soyad, @Musteri_Telefon,
         @Musteri_Arac_Bilgisi, @Musteri_Arac_Yil, @Musteri_Arac_KM,
         @Teklif_Turu, @Uste_Verilen_Fiyat, @Teklif_Durumu, @Aciklama);
    SELECT CAST(SCOPE_IDENTITY() AS INT) AS NewId;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_OnaylaVeAktar]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- ============================================================================
-- 3. TAKAS ONAYLA VE AKTAR PROSEDÜRÜ (HATALARI GİDERİLMİŞ SÜRÜM)
-- ============================================================================
CREATE   PROCEDURE [dbo].[sp_Takas_OnaylaVeAktar]
    @Takas_ID INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRAN;

    DECLARE @EskiSatisId INT;
    DECLARE @MusteriAdSoyad NVARCHAR(120);
    DECLARE @MusteriArac NVARCHAR(150);
    DECLARE @MusteriYil INT;
    DECLARE @MusteriKM INT;
    DECLARE @TeklifTuru NVARCHAR(20);
    DECLARE @UsteFiyat DECIMAL(12, 0);

    SELECT
        @EskiSatisId   = Takas_Istenen_Arac_ID,
        @MusteriAdSoyad = Musteri_Ad_Soyad,
        @MusteriArac   = Musteri_Arac_Bilgisi,
        @MusteriYil    = Musteri_Arac_Yil,
        @MusteriKM     = Musteri_Arac_KM,
        @TeklifTuru    = Teklif_Turu,
        @UsteFiyat     = Uste_Verilen_Fiyat
    FROM dbo.Takas_Teklifleri
    WHERE Takas_ID = @Takas_ID;

    IF @EskiSatisId IS NULL
    BEGIN
        ROLLBACK TRAN;
        RETURN;
    END;

    -- Arac_Hasar boşsa güvenli kayıt oluştur
    IF NOT EXISTS (SELECT 1 FROM dbo.Arac_Hasar)
    BEGIN
        INSERT INTO dbo.Arac_Hasar
            (Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari)
        VALUES
            (NULL, N'Genel', N'Varsayılan', N'Hayır', N'Hatasız boyasız', 0);
    END;

    DECLARE @MarkaId INT     = (SELECT TOP 1 Marka_id FROM dbo.Arac_Marka ORDER BY Marka_id);
    DECLARE @VitesId INT     = (SELECT TOP 1 Vites_id FROM dbo.Arac_Vites ORDER BY Vites_id);
    DECLARE @YakitId INT     = (SELECT TOP 1 Yakit_id FROM dbo.Arac_Yakit_Tipi ORDER BY Yakit_id);
    DECLARE @KaroseriId INT  = (SELECT TOP 1 Karoseri_id FROM dbo.Arac_Karoseri ORDER BY Karoseri_id);
    DECLARE @HasarId INT     = (SELECT TOP 1 Hasar_id FROM dbo.Arac_Hasar ORDER BY Hasar_id);
    DECLARE @SubeId INT      = (SELECT TOP 1 Sube_id FROM dbo.Subeler ORDER BY Sube_id);
    DECLARE @MenseiId INT    = (SELECT TOP 1 mensei_id FROM dbo.Arac_Mensei ORDER BY mensei_id);
    DECLARE @TakasIdFk INT   = (SELECT TOP 1 Takas_id FROM dbo.Arac_Takas ORDER BY Takas_id);
    DECLARE @KimdenId INT    = (SELECT TOP 1 Kimden_id FROM dbo.Arac_Kimden ORDER BY Kimden_id);
    DECLARE @RenkId INT      = (SELECT TOP 1 Renk_id FROM dbo.Arac_Renk ORDER BY Renk_id);
    DECLARE @CekisId INT     = (SELECT TOP 1 cekis_id FROM dbo.Arac_Cekis_Tipi ORDER BY cekis_id);
    DECLARE @DurumId INT     = (SELECT TOP 1 Durum_id FROM dbo.Arac_Durum ORDER BY Durum_id);

    -- Müşteri aracının ilk kelimesinden marka eşleştirme
    DECLARE @IlkKelime NVARCHAR(100) = LTRIM(RTRIM(
        CASE WHEN CHARINDEX(N' ', LTRIM(RTRIM(@MusteriArac))) > 0
             THEN LEFT(LTRIM(RTRIM(@MusteriArac)), CHARINDEX(N' ', LTRIM(RTRIM(@MusteriArac))) - 1)
             ELSE LTRIM(RTRIM(@MusteriArac))
        END
    ));

    DECLARE @EslesenMarkaId INT = (
        SELECT TOP 1 Marka_id
        FROM dbo.Arac_Marka
        WHERE MarkaAdi LIKE @IlkKelime + N'%'
    );

    IF @EslesenMarkaId IS NOT NULL
        SET @MarkaId = @EslesenMarkaId;

    -- Eski ilanın şube ve fiyat bilgilerini baz al
    DECLARE @EskiFiyat DECIMAL(12, 0);
    DECLARE @EskiSubeId INT;
    SELECT TOP 1
        @EskiFiyat = Arac_Fiyat,
        @EskiSubeId = Arac_konumu
    FROM dbo.Arac_Satis
    WHERE Satis_id = @EskiSatisId;

    IF @EskiSubeId IS NOT NULL
        SET @SubeId = @EskiSubeId;

    -- Üste para alındıysa müşteriden gelen aracın piyasa değeri eski ilan fiyatından üste alınan fark düşülerek hesaplanır (eksiye düşerse taban 100.000 TL)
    DECLARE @YeniFiyat DECIMAL(12, 0) = ISNULL(@EskiFiyat, 500000);
    IF @TeklifTuru = N'Üste Para' AND @UsteFiyat > 0
    BEGIN
        SET @YeniFiyat = CASE WHEN (@YeniFiyat - @UsteFiyat) > 100000 THEN (@YeniFiyat - @UsteFiyat) ELSE 100000 END;
    END;

    -- Müşterinin takasla gelen aracını yeni ilan olarak ekle
    INSERT INTO dbo.Arac_Satis
        (Arac_Marka, Arac_Model, Arac_Vites, Arac_Yakit, Arac_Karoseri, Hasar_Kaydi,
         Arac_konumu, Arac_Mensei, Arac_Kilometre, Arac_Yil, Arac_Takas, Arac_Kimden,
         Arac_Renk, Arac_Cekis, Arac_Durum, Arac_Fiyat, Arac_Beygir, Arac_Motor_Hacim_Cc, Randevulu)
    VALUES
        (@MarkaId, @MusteriArac, @VitesId, @YakitId, @KaroseriId, @HasarId,
         @SubeId, @MenseiId, @MusteriKM, @MusteriYil, @TakasIdFk, @KimdenId,
         @RenkId, @CekisId, @DurumId, @YeniFiyat, 110, 1598, N'Randevu Yok');

    -- Onaylanan takas işlemini log tablosuna kaydet
    INSERT INTO dbo.Arac_Satis_Log
        (Satis_id, Islem_Tipi, Arac_Model, Arac_Fiyat, Randevulu, Aciklama)
    VALUES
        (@EskiSatisId, N'TAKAS_ONAY', @MusteriArac, @YeniFiyat, N'Randevu Yok',
         N'Takas onaylandı (' + ISNULL(@MusteriAdSoyad, N'') + N' - ' + @TeklifTuru + N')');

    -- FK döngüsünü kırmak için önce bağlı satırları temizle
    DELETE FROM dbo.Takas_Teklifleri WHERE Takas_Istenen_Arac_ID = @EskiSatisId;
    DELETE FROM dbo.Arac_Randevu WHERE Satis_id = @EskiSatisId;
    DELETE FROM dbo.Randevular WHERE Satis_id = @EskiSatisId;

    UPDATE dbo.Arac_Satis
    SET Hasar_Kaydi = @HasarId
    WHERE Satis_id = @EskiSatisId;

    DELETE FROM dbo.Arac_Hasar WHERE Satis_id = @EskiSatisId;

    -- Verilen aracı ilandan sil
    DELETE FROM dbo.Arac_Satis WHERE Satis_id = @EskiSatisId;

    COMMIT TRAN;
END;

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE dbo.sp_Takas_Select
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.VW_Takas_Teklifleri_Detay ORDER BY Takas_ID DESC;
END;

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_SelectLastId]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Takas_SelectLastId
AS BEGIN SET NOCOUNT ON; SELECT TOP 1 Takas_ID FROM dbo.Takas_Teklifleri ORDER BY Takas_ID DESC; END
GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Delete]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Takas_Teklifleri_Delete]
    @Takas_ID INT
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.sp_Takas_Delete @Takas_ID = @Takas_ID;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_GetLastId]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
CREATE   PROCEDURE [dbo].[sp_Takas_Teklifleri_GetLastId]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP 1 Takas_ID FROM dbo.Takas_Teklifleri ORDER BY Takas_ID DESC;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Insert]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
-- make insert return NewId (override alias)
CREATE   PROCEDURE [dbo].[sp_Takas_Teklifleri_Insert]
    @Takas_Istenen_Arac_ID INT,
    @Musteri_id INT = NULL,
    @Musteri_Ad_Soyad NVARCHAR(120),
    @Musteri_Telefon NVARCHAR(20),
    @Musteri_Arac_Bilgisi NVARCHAR(150),
    @Musteri_Arac_Yil INT,
    @Musteri_Arac_KM INT,
    @Teklif_Turu NVARCHAR(20),
    @Uste_Verilen_Fiyat DECIMAL(12, 0) = 0,
    @Teklif_Durumu NVARCHAR(30) = N'Beklemede',
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Teklif_Turu = N'Kafa Kafaya'
        SET @Uste_Verilen_Fiyat = 0;

    INSERT INTO dbo.Takas_Teklifleri
        (Takas_Istenen_Arac_ID, Musteri_id, Musteri_Ad_Soyad, Musteri_Telefon,
         Musteri_Arac_Bilgisi, Musteri_Arac_Yil, Musteri_Arac_KM,
         Teklif_Turu, Uste_Verilen_Fiyat, Teklif_Durumu, Aciklama)
    VALUES
        (@Takas_Istenen_Arac_ID, @Musteri_id, @Musteri_Ad_Soyad, @Musteri_Telefon,
         @Musteri_Arac_Bilgisi, @Musteri_Arac_Yil, @Musteri_Arac_KM,
         @Teklif_Turu, @Uste_Verilen_Fiyat, @Teklif_Durumu, @Aciklama);
    SELECT CAST(SCOPE_IDENTITY() AS INT) AS NewId;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Select]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

/* Alias SPs for Takas_Teklifleri table name compliance */
CREATE   PROCEDURE [dbo].[sp_Takas_Teklifleri_Select]
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.sp_Takas_Select;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO

CREATE   PROCEDURE [dbo].[sp_Takas_Teklifleri_Update]
    @Takas_ID INT,
    @Teklif_Turu NVARCHAR(20),
    @Uste_Verilen_Fiyat DECIMAL(12, 0),
    @Teklif_Durumu NVARCHAR(30),
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    EXEC dbo.sp_Takas_Update
        @Takas_ID = @Takas_ID,
        @Teklif_Turu = @Teklif_Turu,
        @Uste_Verilen_Fiyat = @Uste_Verilen_Fiyat,
        @Teklif_Durumu = @Teklif_Durumu,
        @Aciklama = @Aciklama;
END

GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Update]    Script Date: 21.12.2026 15:45:06 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Takas_Update
    @Takas_ID INT,
    @Teklif_Turu NVARCHAR(20),
    @Uste_Verilen_Fiyat DECIMAL(12, 0),
    @Teklif_Durumu NVARCHAR(30),
    @Aciklama NVARCHAR(250) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Teklif_Durumu = N'Onayland' + NCHAR(253)
        SET @Teklif_Durumu = N'Onaylandi';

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

    IF @Teklif_Durumu = N'Onaylandi'
    BEGIN
        EXEC dbo.sp_Takas_OnaylaVeAktar @Takas_ID = @Takas_ID;
    END;
END
GO

