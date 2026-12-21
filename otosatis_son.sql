-- Oto_Satis tam kurulum scripti (semasi + veriler + view/sp/trigger)
-- Olusturma: 2026-12-21T16:16:48
USE [master]
GO
IF DB_ID(N'Oto_Satis') IS NULL
BEGIN
    CREATE DATABASE [Oto_Satis]
END
GO
USE [Oto_Satis]
GO

-- ===================== TABLOLAR (FK uyumlu sirada) =====================
/****** Object:  Table [dbo].[Arac_Cekis_Tipi]    Script Date: 21.12.2026 16:16:55 ******/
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
/****** Object:  Table [dbo].[Arac_Durum]    Script Date: 21.12.2026 16:16:55 ******/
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
/****** Object:  Table [dbo].[Arac_Hasar]    Script Date: 21.12.2026 16:16:56 ******/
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
/****** Object:  Table [dbo].[Arac_Karoseri]    Script Date: 21.12.2026 16:16:56 ******/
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
/****** Object:  Table [dbo].[Arac_Kimden]    Script Date: 21.12.2026 16:16:56 ******/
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
/****** Object:  Table [dbo].[Arac_Marka]    Script Date: 21.12.2026 16:16:56 ******/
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
/****** Object:  Table [dbo].[Arac_Mensei]    Script Date: 21.12.2026 16:16:56 ******/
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
/****** Object:  Table [dbo].[Arac_Renk]    Script Date: 21.12.2026 16:16:56 ******/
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
/****** Object:  Table [dbo].[Subeler]    Script Date: 21.12.2026 16:16:57 ******/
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
/****** Object:  Table [dbo].[Arac_Takas]    Script Date: 21.12.2026 16:16:57 ******/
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
/****** Object:  Table [dbo].[Arac_Vites]    Script Date: 21.12.2026 16:16:57 ******/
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
/****** Object:  Table [dbo].[Arac_Yakit_Tipi]    Script Date: 21.12.2026 16:16:57 ******/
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
/****** Object:  Table [dbo].[Arac_Satis]    Script Date: 21.12.2026 16:16:57 ******/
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
/****** Object:  Index [IX_Arac_Satis_Fiyat]    Script Date: 21.12.2026 16:16:57 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Fiyat] ON [dbo].[Arac_Satis]
(
	[Arac_Fiyat] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Marka]    Script Date: 21.12.2026 16:16:57 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Marka] ON [dbo].[Arac_Satis]
(
	[Arac_Marka] ASC
)
INCLUDE([Arac_Model],[Arac_Fiyat],[Arac_Yil],[Arac_Durum]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Marka_Fiyat]    Script Date: 21.12.2026 16:16:57 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Marka_Fiyat] ON [dbo].[Arac_Satis]
(
	[Arac_Marka] ASC,
	[Arac_Fiyat] ASC
)
INCLUDE([Arac_Model],[Arac_Yil],[Arac_Kilometre],[Arac_Takas]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Sube_Durum]    Script Date: 21.12.2026 16:16:57 ******/
CREATE NONCLUSTERED INDEX [IX_Arac_Satis_Sube_Durum] ON [dbo].[Arac_Satis]
(
	[Arac_konumu] ASC,
	[Arac_Durum] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Arac_Satis_Yil_KM]    Script Date: 21.12.2026 16:16:57 ******/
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
/****** Object:  Table [dbo].[Arac_Plaka]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Index [UX_Arac_Plaka_PlakaNo_NotNull]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Table [dbo].[Musteri]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Index [IX_Musteri_AdSoyad]    Script Date: 21.12.2026 16:16:58 ******/
CREATE NONCLUSTERED INDEX [IX_Musteri_AdSoyad] ON [dbo].[Musteri]
(
	[Musteri_Ad_Soyad] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Randevular]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Index [IX_Randevular_Musteri_Tarih]    Script Date: 21.12.2026 16:16:58 ******/
CREATE NONCLUSTERED INDEX [IX_Randevular_Musteri_Tarih] ON [dbo].[Randevular]
(
	[Musteri_id] ASC,
	[Randevu_Tarihi] ASC
)
INCLUDE([Satis_id],[Randevu_Durumu]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Randevular_Satis]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Table [dbo].[Arac_Randevu]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Index [IX_Arac_Randevu_Satis_id]    Script Date: 21.12.2026 16:16:58 ******/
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
/****** Object:  Table [dbo].[Arac_Satis_Log]    Script Date: 21.12.2026 16:16:59 ******/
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
/****** Object:  Table [dbo].[Takas_Teklifleri]    Script Date: 21.12.2026 16:16:59 ******/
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
/****** Object:  Index [IX_Takas_Teklifleri_Arac_Teklif]    Script Date: 21.12.2026 16:16:59 ******/
CREATE NONCLUSTERED INDEX [IX_Takas_Teklifleri_Arac_Teklif] ON [dbo].[Takas_Teklifleri]
(
	[Takas_Istenen_Arac_ID] ASC,
	[Teklif_Turu] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [IX_Takas_Teklifleri_Durum_Arac]    Script Date: 21.12.2026 16:16:59 ******/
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

-- ===================== VERILER =====================
-- Arac_Cekis_Tipi : 4 satir
SET IDENTITY_INSERT [dbo].[Arac_Cekis_Tipi] ON
GO
INSERT INTO [dbo].[Arac_Cekis_Tipi] ([cekis_id], [Arac_cekis]) VALUES (1, N'Arkadan İtiş');
INSERT INTO [dbo].[Arac_Cekis_Tipi] ([cekis_id], [Arac_cekis]) VALUES (2, N'Önden Çekiş');
INSERT INTO [dbo].[Arac_Cekis_Tipi] ([cekis_id], [Arac_cekis]) VALUES (3, N'AWD');
INSERT INTO [dbo].[Arac_Cekis_Tipi] ([cekis_id], [Arac_cekis]) VALUES (4, N'4WD');
GO
SET IDENTITY_INSERT [dbo].[Arac_Cekis_Tipi] OFF
GO
-- Arac_Durum : 4 satir
SET IDENTITY_INSERT [dbo].[Arac_Durum] ON
GO
INSERT INTO [dbo].[Arac_Durum] ([Durum_id], [Arac_Durum]) VALUES (1, N'Satışa Hazır');
INSERT INTO [dbo].[Arac_Durum] ([Durum_id], [Arac_Durum]) VALUES (2, N'Randevu Alındı');
INSERT INTO [dbo].[Arac_Durum] ([Durum_id], [Arac_Durum]) VALUES (3, N'Hazırlanıyor');
INSERT INTO [dbo].[Arac_Durum] ([Durum_id], [Arac_Durum]) VALUES (4, N'Satıldı');
GO
SET IDENTITY_INSERT [dbo].[Arac_Durum] OFF
GO
-- Arac_Hasar : 47 satir
SET IDENTITY_INSERT [dbo].[Arac_Hasar] ON
GO
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (1, NULL, N'Opel', N'Astra J', N'Evet', N'Araba ortadan kesilip eklendi', 650000, N'2026-12-11T21:35:25.823');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (2, NULL, N'Volkswagen', N'Golf', N'Hayır', N'3 değişen, sağ kapı boyalı, şasi podye temiz', 85000, N'2026-12-11T21:35:25.823');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (3, NULL, N'Chevrolet', N'Cruze', N'Hayır', N'Hatasız boyasız', 0, N'2026-12-11T21:35:25.823');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (4, NULL, N'Peugeot', N'3008', N'Hayır', N'Ağır hasar kayıtlı, ön takım ve kaput değişen', 240000, N'2026-12-11T21:35:25.823');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (5, 36, N'Toyota', N'Corolla', N'Hayır', N'Hatasız Boyasız', 0, N'2026-12-11T21:47:38.943');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (6, 35, N'Chevrolet', N'Captiva', N'Hayır', N'Eski Tarihli Kayıt. Araç karıştuığı bi kaza sonucu Sol farı değişmiş, ön tamponu lokal boyanmıştır.', 1560, N'2026-12-11T21:48:25.070');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (7, 34, N'Skoda', N'Scala', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:48:36.413');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (8, 33, N'TOGG', N'T10F', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:48:42.000');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (10, 1, N'Peugeot', N'3008', N'Hayır', N'Hatasız. Sadece kullanıma bağlı çizikler ve ufak göçükler var. ciddi bir şeyi yok.', 0, N'2026-12-11T21:49:26.873');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (11, 2, N'Chevrolet', N'Cruze', N'Hayır', N'HATASIZ BOYASIZ DEĞİŞENSİZZZ', 0, N'2026-12-11T21:49:41.757');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (14, 29, N'Audi', N'Q5', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:50:28.510');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (15, 28, N'Opel', N'Mokka', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:50:35.047');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (17, 6, N'Audi', N'RS6 Avant', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:56:18.427');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (18, 19, N'Cupra', N'Formentor VZ', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:56:18.430');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (19, 23, N'Volkswagen', N'Tiguan', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:56:18.430');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (21, 26, N'Renault', N'Austral', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:56:18.430');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (22, 27, N'BMW', N'520i', N'Hayır', N'Hatasız', 0, N'2026-12-11T21:56:18.437');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (23, 18, N'Skoda', N'Octavia', N'Hayır', N'Hatasız', 0, N'2026-12-11T22:19:35.853');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (25, 8, N'Opel', N'Combo', N'Hayır', N'Ön tampon Boyalı', 15000, N'2026-12-11T23:27:59.537');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (26, 21, N'DS', N'DS 7 Crossback Etoile', N'Hayır', N'Hatasız Boyasız Değişensiz', 0, N'2026-12-11T23:28:16.267');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (27, 9, N'Ford', N'Courier', N'Evet', N'Sıfır Sandık Motor Takıldı. Aracın Tüm airbagleri tamirli olup Kaza sonucu onarılmıştır.', 0, N'2026-12-11T23:29:07.103');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (28, 17, N'Skoda', N'Superb', N'Hayır', N'Hatasız', 0, N'2026-12-11T23:29:22.983');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (29, 16, N'Hyundai', N'Tucson', N'Hayır', N'Hatasız', 0, N'2026-12-11T23:29:33.460');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (31, 10, N'Peugeot', N'308', N'Hayır', N'Far Değşimi sonucu Tramer çıkıyor. Hatasızdır.', 37000, N'2026-12-11T23:30:30.007');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (33, 14, N'BMW', N'320i', N'Hayır', N'Ön 3 parça + Far değişendir.', 174200, N'2026-12-11T23:31:19.443');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (34, 12, N'Alfa Romeo', N'Giulietta', N'Hayır', N'Araç yattığı ve güneş yanığından kaynaklı komple boyalıdır', 0, N'2026-12-11T23:32:00.570');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (35, 13, N'Opel', N'Insignia', N'Hayır', N'Hatasız', 0, N'2026-12-11T23:32:16.147');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (37, 38, N'BMW', N'525d xDrive', N'Hayır', N'Eksper Yapılmadı.', 0, N'2026-12-12T22:05:38.860');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (38, 39, N'BMW', N'320d', N'Hayır', N'Kilometre Orjinalde ekte olup düşürmedir. Araçta 240 bin gözükmektedir. Arka stoplar bagaj ve tampon değiştirilmiştir', 96225, N'2026-12-12T22:07:50.270');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (40, 41, N'Chevrolet', N'Cruze 1.6 LS Plus', N'Hayır', N'On tampon boyali, sol arka camurlukta lokal boya; degisen/parca kaydi yok, agir hasar yok.', 18500, N'2026-12-15T16:52:11.710');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (41, 42, N'Renault', N'Clio 1.3 TCe Touch EDC', N'Hayır', N'Hatasiz, boyasiz; degisen yok, agir hasar yok. Bakimlari duzenli.', 0, N'2026-12-15T16:52:11.720');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (42, 43, N'Opel', N'Astra J 1.3 CDTI Sport', N'Hayır', N'On kaput ve on tampon boyali; degisen parca yok, agir hasar kaydi yok.', 12000, N'2026-12-15T16:52:11.720');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (43, 45, N'Kia', N'Rio 1.4 CVVT Prestige', N'Hayır', N'Hatasiz sayilir; sadece on tampon lokal boya, degisen yok, agir hasar yok.', 3500, N'2026-12-15T16:52:11.720');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (44, 46, N'Renault', N'Megane 1.5 dCi Touch', N'Hayır', N'Sag arka kapi degismis, arka tampon boyali; agir hasar kaydi yok.', 24000, N'2026-12-15T16:52:11.723');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (45, 47, N'Volkswagen', N'Caddy 2.0 TDI Comfort', N'Hayır', N'Sol surgulu kapi boyali, arka tampon lokal boya; mekanik sorun yok, agir hasar yok.', 9000, N'2026-12-15T16:52:11.723');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (46, 48, N'Audi', N'Audi A4 2.0 TDI Multitronic', N'Hayır', N'hatasız', 0, N'2026-12-15T19:19:27.220');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (49, 51, N'Opel', N'Astra K', N'Hayır', N'Demo hasar kaydi - Astra K', 100000, N'2026-12-15T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (50, 52, N'BMW', N'430i Gran Coupe', N'Evet', N'Demo hasar kaydi - 430i Gran Coupe', 220000, N'2026-12-12T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (51, 53, N'Opel', N'Insignia B1 2.0 T GSi', N'Hayır', N'Demo hasar kaydi - Insignia B1 2.0 T GSi', 150000, N'2026-12-09T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (52, 54, N'Volvo', N'S90 (yeni kasa)', N'Hayır', N'Demo hasar kaydi - S90 (yeni kasa)', 0, N'2026-12-06T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (53, 55, N'Toyota', N'Yaris GR', N'Hayır', N'Demo hasar kaydi - Yaris GR', 0, N'2026-12-03T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (54, 56, N'BMW', N'M5 G90', N'Hayır', N'Demo hasar kaydi - M5 G90', 0, N'2026-11-30T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (56, 58, N'Peugeot', N'5008 1.2 Hybrid GT', N'Hayır', N'Demo hasar kaydi - 5008 1.2 Hybrid GT', 90000, N'2026-11-24T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (57, 59, N'Hyundai', N'Ioniq 3', N'Hayır', N'Demo hasar kaydi - Ioniq 3', 0, N'2026-11-21T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (58, 60, N'Hyundai', N'Ioniq 5', N'Hayır', N'Demo hasar kaydi - Ioniq 5', 60000, N'2026-11-18T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (59, 61, N'Hyundai', N'Ioniq 6', N'Hayır', N'Demo hasar kaydi - Ioniq 6', 50000, N'2026-11-15T03:31:14.900');
INSERT INTO [dbo].[Arac_Hasar] ([Hasar_id], [Satis_id], [Arac_Marka], [Arac_Model], [Agir_Hasar_Kaydi], [Hasar_Aciklamasi], [Tramer_Tutari], [Kayit_Tarihi]) VALUES (60, 62, N'Citroen', N'C-Elysee', N'Hayır', N'Hatasız', 0, N'2026-12-18T14:51:30.483');
GO
SET IDENTITY_INSERT [dbo].[Arac_Hasar] OFF
GO
-- Arac_Karoseri : 8 satir
SET IDENTITY_INSERT [dbo].[Arac_Karoseri] ON
GO
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (1, N'Hatchback 5 Kapı');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (2, N'Hatchback 3 Kapı');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (3, N'Sedan');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (4, N'Coupe');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (5, N'SUV');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (6, N'Pickup');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (7, N'Minivan');
INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_id], [Karoseri_tip]) VALUES (8, N'Station Wagon');
GO
SET IDENTITY_INSERT [dbo].[Arac_Karoseri] OFF
GO
-- Arac_Kimden : 2 satir
SET IDENTITY_INSERT [dbo].[Arac_Kimden] ON
GO
INSERT INTO [dbo].[Arac_Kimden] ([Kimden_id], [Kimden]) VALUES (1, N'Otosatış''tan');
INSERT INTO [dbo].[Arac_Kimden] ([Kimden_id], [Kimden]) VALUES (2, N'Yurtdışından İthal Sıfır');
GO
SET IDENTITY_INSERT [dbo].[Arac_Kimden] OFF
GO
-- Arac_Marka : 29 satir
SET IDENTITY_INSERT [dbo].[Arac_Marka] ON
GO
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (1, N'Opel');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (2, N'Volkswagen');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (3, N'Seat');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (4, N'Skoda');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (5, N'Cupra');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (6, N'Audi');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (7, N'BMW');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (8, N'Peugeot');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (9, N'Dacia');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (10, N'Renault');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (11, N'Mercedes-Benz');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (12, N'Chevrolet');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (13, N'GMC');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (14, N'Cadillac');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (15, N'Fiat');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (16, N'Alfa Romeo');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (17, N'Citroen');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (18, N'DS');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (19, N'Ford');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (20, N'Hyundai');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (21, N'Honda');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (22, N'KIA');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (23, N'Toyota');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (24, N'Mazda');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (25, N'Suzuki');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (26, N'Nissan');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (27, N'Volvo');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (28, N'TOGG');
INSERT INTO [dbo].[Arac_Marka] ([Marka_id], [MarkaAdi]) VALUES (29, N'Porsche');
GO
SET IDENTITY_INSERT [dbo].[Arac_Marka] OFF
GO
-- Arac_Mensei : 11 satir
SET IDENTITY_INSERT [dbo].[Arac_Mensei] ON
GO
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (1, N'Almanya');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (2, N'Fransa');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (3, N'Japonya');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (4, N'Güney Kore');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (5, N'ABD');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (6, N'İtalya');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (7, N'İspanya');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (8, N'Çekya');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (9, N'Romanya');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (10, N'İsveç');
INSERT INTO [dbo].[Arac_Mensei] ([mensei_id], [mensei]) VALUES (11, N'Türkiye');
GO
SET IDENTITY_INSERT [dbo].[Arac_Mensei] OFF
GO
-- Arac_Renk : 21 satir
SET IDENTITY_INSERT [dbo].[Arac_Renk] ON
GO
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (1, N'Estoril Mavi');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (2, N'Beyaz');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (3, N'İnci Beyazı');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (4, N'Siyah');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (5, N'Metalik Siyah');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (6, N'Gri');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (7, N'Metalik Gri');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (8, N'Gümüş Gri');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (9, N'Füme');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (10, N'Antrasit');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (11, N'Kırmızı');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (12, N'Bordo');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (13, N'Mavi');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (14, N'Lacivert');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (15, N'Turkuaz');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (16, N'Yeşil');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (17, N'Haki');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (18, N'Sarı');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (19, N'Turuncu');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (20, N'Kahverengi');
INSERT INTO [dbo].[Arac_Renk] ([Renk_id], [Arac_Renk]) VALUES (21, N'Bej');
GO
SET IDENTITY_INSERT [dbo].[Arac_Renk] OFF
GO
-- Subeler : 10 satir
SET IDENTITY_INSERT [dbo].[Subeler] ON
GO
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (1, N'Ankara', N'iletisim@otosatis.ankara.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (2, N'Istanbul', N'iletisim@otosatis.istanbul.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (3, N'Bursa', N'iletisim@otosatis.bursa.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (4, N'Samsun', N'iletisim@otosatis.samsun.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (5, N'Izmir', N'iletisim@otosatis.izmir.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (6, N'Antalya', N'iletisim@otosatis.antalya.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (7, N'Mersin', N'iletisim@otosatis.mersin.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (8, N'Afyonkarahisar', N'iletisim@otosatis.afyonkarahisar.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (9, N'Diyarbakır', N'iletisim@otosatis.diyarbakir.co');
INSERT INTO [dbo].[Subeler] ([Sube_id], [Sube_adi], [Sube_iletisim]) VALUES (10, N'Eskişehir', N'iletisim@otosatis.eskisehir.co');
GO
SET IDENTITY_INSERT [dbo].[Subeler] OFF
GO
-- Arac_Takas : 2 satir
SET IDENTITY_INSERT [dbo].[Arac_Takas] ON
GO
INSERT INTO [dbo].[Arac_Takas] ([Takas_id], [Takas]) VALUES (1, N'Evet');
INSERT INTO [dbo].[Arac_Takas] ([Takas_id], [Takas]) VALUES (2, N'Hayır');
GO
SET IDENTITY_INSERT [dbo].[Arac_Takas] OFF
GO
-- Arac_Vites : 2 satir
SET IDENTITY_INSERT [dbo].[Arac_Vites] ON
GO
INSERT INTO [dbo].[Arac_Vites] ([Vites_id], [Vites_tipi]) VALUES (1, N'Manuel');
INSERT INTO [dbo].[Arac_Vites] ([Vites_id], [Vites_tipi]) VALUES (2, N'Otomatik');
GO
SET IDENTITY_INSERT [dbo].[Arac_Vites] OFF
GO
-- Arac_Yakit_Tipi : 7 satir
SET IDENTITY_INSERT [dbo].[Arac_Yakit_Tipi] ON
GO
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (1, N'Benzin');
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (2, N'LPG');
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (3, N'E-HEV');
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (4, N'MHEV');
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (5, N'PHEV');
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (6, N'Dizel');
INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_id], [Yakit_turu]) VALUES (7, N'Elektrikli');
GO
SET IDENTITY_INSERT [dbo].[Arac_Yakit_Tipi] OFF
GO
-- Arac_Satis : 45 satir
SET IDENTITY_INSERT [dbo].[Arac_Satis] ON
GO
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (1, 8, N'3008', 2, 6, 5, 10, 3, 2, 48000, 2023, 1, 1, 2, 2, 2, 1805000, 130, 1499, N'Kapora alındı araç satılacak.');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (2, 12, N'Cruze', 2, 2, 3, 11, 7, 5, 169200, 2012, 1, 1, 11, 2, 4, 595000, 124, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (6, 6, N'RS6 Avant', 2, 1, 8, 17, 2, 1, 0, 2026, 2, 2, 4, 3, 1, 16500000, 630, 3996, N'Özel sipariş');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (8, 1, N'Combo', 2, 6, 7, 25, 4, 1, 112000, 2021, 2, 1, 2, 2, 3, 860000, 102, 1499, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (9, 19, N'Courier', 1, 6, 7, 27, 6, 5, 149200, 2016, 1, 1, 1, 2, 4, 530000, 75, 1499, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (10, 8, N'308', 2, 1, 1, 31, 7, 2, 22000, 2024, 2, 1, 13, 2, 1, 1690000, 130, 1199, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (12, 16, N'Giulietta', 2, 1, 1, 34, 2, 6, 136000, 2016, 2, 1, 11, 2, 3, 940000, 120, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (13, 1, N'Insignia', 2, 6, 3, 35, 3, 1, 128000, 2019, 2, 1, 6, 2, 2, 1490000, 170, 1956, N'Takas değerlendirmesi ve ekspertiz');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (14, 7, N'320i', 2, 1, 3, 33, 5, 1, 84000, 2020, 1, 1, 2, 1, 4, 2450000, 170, 1597, N'Test sürüşü yapıldı, dönüş beklenecek');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (16, 20, N'Tucson', 2, 1, 5, 29, 2, 4, 34000, 2024, 1, 1, 1, 2, 3, 2280000, 136, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (17, 4, N'Superb', 2, 4, 3, 28, 9, 8, 14000, 2025, 1, 1, 4, 2, 1, 2650000, 150, 1498, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (18, 4, N'Octavia', 2, 1, 3, 23, 8, 8, 46000, 2023, 1, 1, 2, 2, 1, 1590000, 110, 999, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (19, 5, N'Formentor VZ', 2, 1, 5, 18, 4, 7, 1200, 2026, 2, 2, 4, 3, 4, 4335000, 310, 1984, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (21, 18, N'DS 7 Crossback Etoile', 2, 5, 5, 26, 5, 2, 39000, 2023, 1, 1, 4, 3, 1, 3150000, 300, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (23, 2, N'Tiguan', 2, 4, 5, 19, 3, 1, 0, 2026, 2, 1, 14, 2, 2, 2750000, 150, 1498, N'Sıfır araç test ve paket bilgisi');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (26, 10, N'Austral', 2, 4, 5, 21, 3, 2, 0, 2026, 2, 1, 6, 2, 1, 2180000, 160, 1332, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (27, 7, N'520i', 2, 1, 3, 22, 3, 1, 1200, 2026, 2, 1, 2, 1, 4, 4185000, 190, 1998, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (28, 1, N'Mokka', 2, 1, 5, 15, 5, 1, 0, 2026, 2, 1, 11, 2, 3, 1620000, 130, 1199, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (29, 6, N'Q5', 2, 1, 5, 14, 6, 1, 0, 2026, 2, 1, 1, 2, 1, 4650000, 204, 1968, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (33, 28, N'T10F', 2, 7, 3, 8, 2, 11, 0, 2026, 2, 1, 4, 1, 1, 2400000, 218, 160, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (34, 4, N'Scala', 2, 1, 1, 7, 6, 8, 7201, 2026, 2, 1, 5, 2, 3, 2410000, 150, 1498, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (35, 12, N'Captiva', 2, 6, 5, 6, 2, 5, 152650, 2012, 1, 1, 2, 2, 3, 800000, 163, 1997, N'Ekspertiz için gelinecel.');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (36, 23, N'Corolla', 2, 3, 3, 5, 8, 3, 21000, 2025, 1, 1, 13, 2, 3, 2150000, 140, 1798, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (38, 7, N'525d xDrive', 2, 6, 3, 37, 2, 1, 132550, 2014, 1, 1, 1, 3, 3, 2115000, 220, 1997, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (39, 7, N'320d', 2, 6, 3, 38, 8, 1, 325600, 2014, 1, 1, 1, 1, 3, 1500000, 184, 1997, N'Araç incelemesi');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (41, 12, N'Cruze 1.6 LS Plus', 1, 1, 3, 40, 1, 1, 177200, 2012, 1, 1, 1, 1, 1, 710000, 124, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (42, 10, N'Clio 1.3 TCe Touch EDC', 2, 1, 1, 41, 10, 2, 30000, 2022, 1, 1, 1, 2, 1, 1185000, 130, 1332, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (43, 1, N'Astra J 1.3 CDTI Sport', 1, 6, 1, 42, 1, 1, 171000, 2013, 1, 1, 1, 1, 1, 685000, 95, 1248, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (45, 22, N'Rio 1.4 CVVT Prestige', 2, 1, 1, 43, 10, 1, 71000, 2019, 1, 1, 1, 1, 1, 895000, 100, 1368, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (46, 10, N'Megane 1.5 dCi Touch', 1, 6, 3, 44, 1, 1, 134000, 2017, 1, 1, 1, 1, 1, 875000, 110, 1461, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (47, 2, N'Caddy 2.0 TDI Comfort', 1, 6, 7, 45, 10, 1, 131000, 2018, 1, 1, 1, 1, 1, 985000, 102, 1968, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (48, 6, N'Audi A4 2.0 TDI Multitronic', 1, 1, 1, 46, 9, 1, 183000, 2013, 1, 1, 1, 1, 1, 1290000, 110, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (49, 19, N'Ford Courier 1.5 TDCi Titanium', 1, 1, 1, 1, 8, 1, 73000, 2021, 1, 1, 1, 1, 1, 115000, 110, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (50, 15, N'Fiat 500L 1.3 MultiJet Popstar', 1, 1, 1, 1, 5, 1, 113000, 2016, 1, 1, 1, 1, 1, 1335000, 110, 1598, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (51, 1, N'Astra K', 1, 1, 1, 49, 2, 1, 78000, 2016, 2, 1, 2, 2, 4, 620000, 165, 1200, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (52, 7, N'430i Gran Coupe', 2, 1, 4, 50, 3, 1, 34000, 2021, 2, 1, 3, 3, 4, 2850000, 210, 1400, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (53, 1, N'Insignia B1 2.0 T GSi', 2, 6, 3, 51, 4, 1, 62000, 2019, 1, 1, 4, 4, 1, 980000, 255, 1600, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (54, 27, N'S90 (yeni kasa)', 2, 5, 3, 52, 5, 10, 18000, 2023, 2, 2, 5, 3, 2, 2950000, 300, 1800, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (55, 23, N'Yaris GR', 1, 1, 2, 53, 6, 3, 12000, 2022, 2, 2, 6, 2, 3, 1850000, 345, 2000, N'Özel sipariş');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (56, 7, N'M5 G90', 2, 1, 3, 54, 7, 1, 3000, 2025, 1, 2, 7, 3, 1, 6500000, 120, 1000, N'Özel sipariş');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (58, 8, N'5008 1.2 Hybrid GT', 2, 5, 5, 56, 9, 2, 41000, 2022, 2, 1, 9, 2, 1, 1450000, 145, 1400, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (59, 20, N'Ioniq 3', 2, 7, 1, 57, 10, 4, 2000, 2025, 1, 1, 10, 2, 1, 1750000, 255, 1600, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (60, 20, N'Ioniq 5', 2, 7, 5, 58, 1, 4, 38000, 2022, 2, 1, 11, 3, 2, 1650000, 300, 1800, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (61, 20, N'Ioniq 6', 2, 7, 3, 59, 2, 4, 26000, 2023, 2, 1, 12, 4, 3, 1850000, 345, 2000, N'Randevu Yok');
INSERT INTO [dbo].[Arac_Satis] ([Satis_id], [Arac_Marka], [Arac_Model], [Arac_Vites], [Arac_Yakit], [Arac_Karoseri], [Hasar_Kaydi], [Arac_konumu], [Arac_Mensei], [Arac_Kilometre], [Arac_Yil], [Arac_Takas], [Arac_Kimden], [Arac_Renk], [Arac_Cekis], [Arac_Durum], [Arac_Fiyat], [Arac_Beygir], [Arac_Motor_Hacim_Cc], [Randevulu]) VALUES (62, 17, N'C-Elysee', 1, 6, 3, 60, 10, 2, 125600, 2016, 1, 1, 2, 2, 3, 685000, 92, 1561, N'Randevu Yok');
GO
SET IDENTITY_INSERT [dbo].[Arac_Satis] OFF
GO
-- Arac_Plaka : 41 satir
SET IDENTITY_INSERT [dbo].[Arac_Plaka] ON
GO
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (1, 1, N'21 AFA 419', N'2026-12-16T01:45:31.123');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (2, 2, N'41 TRG 141', N'2026-12-16T01:45:31.130');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (4, 6, N'37 N 638', N'2026-12-16T01:45:31.130');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (5, 8, N'34 N 722', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (6, 9, N'49 DA 646', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (7, 10, N'52 FG 546', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (9, 12, N'64 DE 553', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (10, 13, N'22 K 823', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (11, 14, N'76 DD 783', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (13, 16, N'63 FB 501', N'2026-12-16T01:45:31.133');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (14, 17, N'46 T 939', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (15, 18, N'11 AKN 206', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (16, 19, N'09 CE 975', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (17, 21, N'62 EE 494', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (18, 23, N'76 EE 974', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (19, 26, N'39 EE 700', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (20, 27, N'50 MRT 495', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (21, 28, N'32 AN 377', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (22, 29, N'38 KM 404', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (23, 33, N'78 BB 988', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (24, 34, N'01 EF 320', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (25, 35, N'38 AA 136', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (26, 36, N'38 DMR 645', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (27, 38, N'74 DMR 210', N'2026-12-16T01:45:31.137');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (28, 39, N'12 FB 565', N'2026-12-16T01:45:31.140');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (29, 41, N'36 GT 443', N'2026-12-16T01:45:31.140');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (30, 42, N'02 EM 451', N'2026-12-16T01:45:31.140');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (31, 43, N'77 ER 776', N'2026-12-16T01:45:31.143');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (32, 45, N'56 EM 763', N'2026-12-16T01:45:31.143');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (33, 46, N'42 CE 322', N'2026-12-16T01:45:31.143');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (34, 47, N'02 EF 810', N'2026-12-16T01:45:31.143');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (35, 48, N'05 EF 574', N'2026-12-16T01:45:31.143');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (36, 49, N'20 ALP 135', N'2026-12-18T14:34:25.457');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (37, 61, N'34 ION 600', N'2026-12-18T14:34:37.363');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (38, 60, N'34 ION 500', N'2026-12-18T14:34:55.107');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (39, 59, N'34 ION 300', N'2026-12-18T14:35:04.760');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (40, 58, N'34 GUA 888', N'2026-12-18T14:35:28.150');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (41, 56, N'06 M 5555', N'2026-12-18T14:36:18.790');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (42, 55, N'34 YRS 34', N'2026-12-18T14:36:31.153');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (43, 54, N'16 AUU 955', N'2026-12-18T14:36:48.183');
INSERT INTO [dbo].[Arac_Plaka] ([Plaka_id], [Satis_id], [Plaka_No], [Kayit_Tarihi]) VALUES (44, 62, N'20 APM 700', N'2026-12-18T14:51:05.713');
GO
SET IDENTITY_INSERT [dbo].[Arac_Plaka] OFF
GO
-- Musteri : 16 satir
SET IDENTITY_INSERT [dbo].[Musteri] ON
GO
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (1, N'Fevzi Arda Dilek', N'05515145631');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (2, N'Mehmet Karahanlı', N'03124985613');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (3, N'Polat Alemdar', N'05445718686');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (4, N'Abdülhey Çoban', N'04451135252');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (5, N'Abuzer Kömürcü', N'03124778431');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (6, N'Erdal Kömürcü', N'02124963131');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (7, N'Elif Eylül', N'05896553475');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (8, N'Halil İbrahim Kapar', N'03124775454');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (9, N'Duran Şatıroğlu', N'05067854747');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (10, N'Seyfullah Yördem', N'05627116369');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (11, N'Yıldız', N'05412124334');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (12, N'Dilek', N'05067344473');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (13, N'Korkmaz', N'-');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (14, N'Esenbuğa', N'3554213543');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (15, N'D.', N'Belirtilmedi.');
INSERT INTO [dbo].[Musteri] ([Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (16, N'sik', N'03131313131');
GO
SET IDENTITY_INSERT [dbo].[Musteri] OFF
GO
-- Randevular : 8 satir
SET IDENTITY_INSERT [dbo].[Randevular] ON
GO
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (1, 1, 1, N'2026-12-10', N'Onaylandı', N'Test sürüşü ', N'Fevzi Arda Dilek');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (2, 2, 2, N'2026-12-11', N'Beklemede', N'Ekspertiz ', N'Mehmet Karahanlı');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (5, 5, 6, N'2026-12-14', N'Onaylandı', N'Özel sipariş', N'Abuzer Kömürcü');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (6, 6, 13, N'2026-12-15', N'Beklemede', N'Takas değerlendirmesi ve ekspertiz', N'Erdal Kömürcü');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (7, 7, 14, N'2026-12-16', N'Tamamlandı', N'Test sürüşü yapıldı, dönüş beklenecek', N'Elif Eylül');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (8, 8, 19, N'2026-12-17', N'Beklemede', N'Performans serisi inceleme', N'Halil İbrahim Kapar');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (9, 9, 23, N'2026-12-18', N'Onaylandı', N'Sıfır araç test ve paket bilgisi', N'Duran Şatıroğlu');
INSERT INTO [dbo].[Randevular] ([Randevu_id], [Musteri_id], [Satis_id], [Randevu_Tarihi], [Randevu_Durumu], [Aciklama], [Randevu_Alan_Kisi]) VALUES (10, 10, 27, N'2026-12-19', N'İptal', N'İptal.', N'Seyfullah Yördem');
GO
SET IDENTITY_INSERT [dbo].[Randevular] OFF
GO
-- Arac_Randevu : 7 satir
SET IDENTITY_INSERT [dbo].[Arac_Randevu] ON
GO
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (1, 6, 9, 1, N'Audi', N'RS6 Avant', 2026, N'05067854747', N'Özel sipariş', N'2026-12-11T20:53:54.133', N'Duran Şatıroğlu');
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (2, 13, 6, 2, N'Opel', N'Insignia', 2019, N'02124963131', N'Takas değerlendirmesi ve ekspertiz', N'2026-12-11T20:53:54.133', N'Erdal Kömürcü');
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (5, 23, 3, 5, N'Volkswagen', N'Tiguan', 2026, N'05445718686', N'Sıfır araç test ve paket bilgisi', N'2026-12-11T20:53:54.133', N'Polat Alemdar');
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (7, 14, 10, 7, N'BMW', N'320i', 2020, N'05627116369', N'Test sürüşü yapıldı, dönüş beklenecek', N'2026-12-11T20:53:54.133', N'Seyfullah Yördem');
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (10, 1, 12, 9, N'Peugeot', N'3008', 2023, N'031313131', N'Kapora alındı araç satılacak.', N'2026-12-11T21:06:50.707', N'Erden Aşık');
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (11, 35, 13, 10, N'Chevrolet', N'Captiva', 2012, N'-', N'Ekspertiz için gelinecel.', N'2026-12-11T21:28:21.417', N'Ali Korkmaz');
INSERT INTO [dbo].[Arac_Randevu] ([Arac_Randevu_id], [Satis_id], [Musteri_id], [Randevu_id], [Arac_Marka], [Arac_Model], [Arac_Yil], [Iletisim_No], [Randevu_Notu], [Randevu_Tarihi], [Musteri_Ad_Soyad]) VALUES (13, 39, 15, 1, N'BMW', N'320d', 2014, N'Belirtilmedi.', N'Araç incelemesi', N'2026-12-14T16:31:48.323', N'Arda D.');
GO
SET IDENTITY_INSERT [dbo].[Arac_Randevu] OFF
GO
-- Arac_Satis_Log : 337 satir
SET IDENTITY_INSERT [dbo].[Arac_Satis_Log] ON
GO
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (1, 42, N'INSERT', N'Clio', 1560000, N'Randevu Yok', N'2026-12-14T20:44:58.430', N'Yeni araç ilanı eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (2, 43, N'INSERT', N'Opel Astra J 1.3 CDTI Sport', 960000, N'Randevu Yok', N'2026-12-14T22:21:33.400', N'Yeni araç ilanı eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (3, NULL, N'TAKAS_ONAY', N'Opel Astra J 1.3 CDTI Sport', 960000, N'Randevu Yok', N'2026-12-14T22:21:33.400', N'Takas onaylandı (Berna Öztürk - Üste Para)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (4, NULL, N'UPDATE', N'Egea', 1562000, N'Randevu Yok', N'2026-12-14T22:21:33.493', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (5, NULL, N'DELETE', N'Egea', 1562000, N'Randevu Yok', N'2026-12-14T22:21:33.500', N'Araç ilanı silindi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (9, 45, N'INSERT', N'Kia Rio 1.4 CVVT Prestige', 1050000, N'Randevu Yok', N'2026-12-14T22:23:41.110', N'Yeni araç ilanı eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (10, NULL, N'TAKAS_ONAY', N'Kia Rio 1.4 CVVT Prestige', 1050000, N'Randevu Yok', N'2026-12-14T22:23:41.113', N'Takas onaylandı (Gülşah Eroğlu - Üste Para)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (11, NULL, N'UPDATE', N'Grandland', 2250000, N'Randevu Yok', N'2026-12-14T22:23:41.120', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (12, 2, N'UPDATE', N'Cruze', 610000, N'Randevu Yok', N'2026-12-14T22:23:41.127', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (13, NULL, N'UPDATE', N'Grandland', 2250000, N'Randevu Yok', N'2026-12-14T22:23:41.143', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (14, NULL, N'UPDATE', N'Grandland', 2250000, N'Randevu Yok', N'2026-12-14T22:23:41.170', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (15, NULL, N'UPDATE', N'Grandland', 2250000, N'Randevu Yok', N'2026-12-14T22:23:41.170', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (16, NULL, N'DELETE', N'Grandland', 2250000, N'Randevu Yok', N'2026-12-14T22:23:41.170', N'Araç ilanı silindi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (17, 46, N'INSERT', N'Renault Megane 1.5 dCi Touch', 2290000, N'Randevu Yok', N'2026-12-14T22:24:06.513', N'Yeni araç ilanı eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (18, NULL, N'TAKAS_ONAY', N'Renault Megane 1.5 dCi Touch', 2290000, N'Randevu Yok', N'2026-12-14T22:24:06.513', N'Takas onaylandı (Selin Demir - Üste Para)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (19, NULL, N'UPDATE', N'C200', 3850000, N'Randevu Yok', N'2026-12-14T22:24:06.587', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (20, NULL, N'DELETE', N'C200', 3850000, N'Randevu Yok', N'2026-12-14T22:24:06.587', N'Araç ilanı silindi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (21, 47, N'INSERT', N'Volkswagen Caddy 2.0 TDI Comfort', 1030000, N'Randevu Yok', N'2026-12-15T11:26:17.283', N'Yeni araç ilanı eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (22, NULL, N'TAKAS_ONAY', N'Volkswagen Caddy 2.0 TDI Comfort', 1030000, N'Randevu Yok', N'2026-12-15T11:26:17.283', N'Takas onaylandı (Salih Yiğit - Üste Para)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (23, NULL, N'UPDATE', N'X5 3.0d', 1150000, N'Randevu Yok', N'2026-12-15T11:26:17.340', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (24, NULL, N'DELETE', N'X5 3.0d', 1150000, N'Randevu Yok', N'2026-12-15T11:26:17.340', N'Araç ilanı silindi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (25, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T11:26:21.923', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (26, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T11:26:21.923', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (27, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T11:26:21.927', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (28, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T11:26:21.927', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (29, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T11:26:21.927', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (30, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T11:26:21.927', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (31, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T11:26:21.930', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (32, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T11:26:21.930', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (33, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T11:26:25.197', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (34, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T11:26:25.197', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (35, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T11:26:25.197', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (36, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T11:26:25.197', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (37, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T11:26:25.197', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (38, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T11:26:25.200', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (39, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T11:26:25.200', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (40, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T11:26:25.200', N'Mevcut araç ilanı güncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (47, 41, N'UPDATE', N'Cruze 1.6 LS Plus', 725000, N'Randevu Yok', N'2026-12-15T16:52:11.703', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (48, 42, N'UPDATE', N'Clio 1.3 TCe Touch EDC', 1185000, N'Randevu Yok', N'2026-12-15T16:52:11.707', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (49, 43, N'UPDATE', N'Astra J 1.3 CDTI Sport', 685000, N'Randevu Yok', N'2026-12-15T16:52:11.707', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (50, 45, N'UPDATE', N'Rio 1.4 CVVT Prestige', 895000, N'Randevu Yok', N'2026-12-15T16:52:11.707', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (51, 46, N'UPDATE', N'Megane 1.5 dCi Touch', 875000, N'Randevu Yok', N'2026-12-15T16:52:11.707', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (52, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'Randevu Yok', N'2026-12-15T16:52:11.710', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (53, 41, N'UPDATE', N'Cruze 1.6 LS Plus', 725000, N'Randevu Yok', N'2026-12-15T16:52:11.717', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (54, 41, N'UPDATE', N'Cruze 1.6 LS Plus', 725000, N'Randevu Yok', N'2026-12-15T16:52:11.717', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (55, 42, N'UPDATE', N'Clio 1.3 TCe Touch EDC', 1185000, N'Randevu Yok', N'2026-12-15T16:52:11.720', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (56, 42, N'UPDATE', N'Clio 1.3 TCe Touch EDC', 1185000, N'Randevu Yok', N'2026-12-15T16:52:11.720', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (57, 43, N'UPDATE', N'Astra J 1.3 CDTI Sport', 685000, N'Randevu Yok', N'2026-12-15T16:52:11.720', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (58, 43, N'UPDATE', N'Astra J 1.3 CDTI Sport', 685000, N'Randevu Yok', N'2026-12-15T16:52:11.720', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (59, 45, N'UPDATE', N'Rio 1.4 CVVT Prestige', 895000, N'Randevu Yok', N'2026-12-15T16:52:11.720', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (60, 45, N'UPDATE', N'Rio 1.4 CVVT Prestige', 895000, N'Randevu Yok', N'2026-12-15T16:52:11.723', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (61, 46, N'UPDATE', N'Megane 1.5 dCi Touch', 875000, N'Randevu Yok', N'2026-12-15T16:52:11.723', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (62, 46, N'UPDATE', N'Megane 1.5 dCi Touch', 875000, N'Randevu Yok', N'2026-12-15T16:52:11.723', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (63, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'Randevu Yok', N'2026-12-15T16:52:11.723', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (64, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'Randevu Yok', N'2026-12-15T16:52:11.723', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (65, 48, N'INSERT', N'Audi A4 2.0 TDI Multitronic', 1290000, N'Randevu Yok', N'2026-12-15T19:18:41.260', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (66, NULL, N'TAKAS_ONAY', N'Audi A4 2.0 TDI Multitronic', 1290000, N'Randevu Yok', N'2026-12-15T19:18:41.260', N'Takas onaylandı (Erkan Demirci - Kafa Kafaya)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (67, NULL, N'UPDATE', N'2008', 1290000, N'Randevu Yok', N'2026-12-15T19:18:41.363', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (68, NULL, N'DELETE', N'2008', 1290000, N'Randevu Yok', N'2026-12-15T19:18:41.370', N'Arac ilani silindi (Eski Satis_id=7)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (69, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T19:19:01.900', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (70, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T19:19:01.903', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (71, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T19:19:01.910', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (72, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T19:19:01.910', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (73, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T19:19:01.913', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (74, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T19:19:01.913', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (75, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T19:19:01.917', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (76, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T19:19:01.917', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (77, 48, N'UPDATE', N'Audi A4 2.0 TDI Multitronic', 1290000, N'Randevu Yok', N'2026-12-15T19:19:27.220', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (78, 48, N'UPDATE', N'Audi A4 2.0 TDI Multitronic', 1290000, N'Randevu Yok', N'2026-12-15T19:19:27.223', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (79, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T19:19:28.363', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (80, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T19:19:28.367', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (81, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T19:19:28.367', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (82, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T19:19:28.370', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (83, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T19:19:28.377', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (84, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T19:19:28.383', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (85, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T19:19:28.387', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (86, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T19:19:28.387', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (87, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T19:19:29.173', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (88, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T19:19:29.173', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (89, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T19:19:29.177', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (90, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T19:19:29.177', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (91, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T19:19:29.177', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (92, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T19:19:29.180', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (93, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T19:19:29.180', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (94, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T19:19:29.180', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (95, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T21:14:27.460', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (96, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T21:14:27.463', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (97, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T21:14:27.467', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (98, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T21:14:27.467', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (99, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T21:14:27.467', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (100, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T21:14:27.470', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (101, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T21:14:27.470', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (102, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T21:14:27.473', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (103, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-15T21:14:31.797', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (104, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-15T21:14:31.827', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (105, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-15T21:14:31.830', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (106, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-15T21:14:31.833', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (107, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-15T21:14:31.833', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (108, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-15T21:14:31.840', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (109, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-15T21:14:31.840', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (110, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-15T21:14:31.847', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (111, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-16T12:23:14.830', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (112, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-16T12:23:14.843', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (113, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-16T12:23:14.857', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (114, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-16T12:23:14.857', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (115, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-16T12:23:14.860', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (116, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-16T12:23:14.863', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (117, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-16T12:23:14.867', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (118, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-16T12:23:14.870', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (119, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-16T13:04:12.930', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (120, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-16T13:04:13.067', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (121, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-16T13:04:13.097', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (122, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-16T13:04:13.100', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (123, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-16T13:04:13.100', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (124, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-16T13:04:13.103', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (125, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-16T13:04:13.107', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (126, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-16T13:04:13.113', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (127, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-16T13:09:08.343', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (128, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-16T13:09:08.347', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (129, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-16T13:09:08.347', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (130, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-16T13:09:08.347', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (131, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-16T13:09:08.350', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (132, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-16T13:09:08.350', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (133, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-16T13:09:08.350', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (134, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-16T13:09:08.353', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (135, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-16T16:09:19.320', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (136, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-16T16:09:19.320', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (137, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Performans serisi inceleme', N'2026-12-16T16:09:19.320', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (138, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-16T16:09:19.323', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (139, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-16T16:09:19.323', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (140, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-16T16:09:19.323', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (141, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-16T16:09:19.323', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (142, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-16T16:09:19.327', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (143, 49, N'INSERT', N'Ford Courier 1.5 TDCi Titanium', 115000, N'Randevu Yok', N'2026-12-16T19:09:09.487', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (144, NULL, N'TAKAS_ONAY', N'Ford Courier 1.5 TDCi Titanium', 115000, N'Randevu Yok', N'2026-12-16T19:09:09.490', N'Takas onaylandı (Sinan Ersoy - Üste Para)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (145, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-16T19:09:09.530', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (146, NULL, N'UPDATE', N'Astra J', 280000, N'Randevu Yok', N'2026-12-16T19:09:09.553', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (147, NULL, N'UPDATE', N'Astra J', 280000, N'Randevu Yok', N'2026-12-16T19:09:09.577', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (148, NULL, N'UPDATE', N'Astra J', 280000, N'Randevu Yok', N'2026-12-16T19:09:09.577', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (149, NULL, N'DELETE', N'Astra J', 280000, N'Randevu Yok', N'2026-12-16T19:09:09.580', N'Arac ilani silindi (Eski Satis_id=3)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (150, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-16T19:09:13.790', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (151, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-16T19:09:13.793', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (152, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-16T19:09:13.793', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (153, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-16T19:09:13.797', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (154, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-16T19:09:13.797', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (155, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-16T19:09:13.800', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (156, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-16T19:09:13.800', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (157, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-16T19:09:13.800', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (158, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-16T19:09:17.947', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (159, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-16T19:09:17.953', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (160, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-16T19:09:17.957', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (161, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-16T19:09:17.957', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (162, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-16T19:09:17.960', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (163, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-16T19:09:17.960', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (164, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-16T19:09:17.960', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (165, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-16T19:09:17.963', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (166, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T10:28:43.210', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (167, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T10:28:43.213', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (168, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T10:28:43.213', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (169, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T10:28:43.213', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (170, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T10:28:43.213', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (171, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T10:28:43.217', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (172, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T10:28:43.217', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (173, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T10:28:43.217', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (174, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'araba alcak', N'2026-12-17T14:56:32.853', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (175, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'araba alcak', N'2026-12-17T14:56:32.857', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (176, 50, N'INSERT', N'Fiat 500L 1.3 MultiJet Popstar', 1335000, N'Randevu Yok', N'2026-12-17T14:57:41.023', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (177, NULL, N'TAKAS_ONAY', N'Fiat 500L 1.3 MultiJet Popstar', 1335000, N'Randevu Yok', N'2026-12-17T14:57:41.023', N'Takas onaylandı (Ezgi Turan - Üste Para)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (178, NULL, N'UPDATE', N'Kona', 1540000, N'Randevu Yok', N'2026-12-17T14:57:41.133', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (179, NULL, N'DELETE', N'Kona', 1540000, N'Randevu Yok', N'2026-12-17T14:57:41.207', N'Arac ilani silindi (Eski Satis_id=15)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (180, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T14:57:49.073', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (181, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T14:57:49.077', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (182, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T14:57:49.077', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (183, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T14:57:49.080', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (184, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T14:57:49.080', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (185, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T14:57:49.080', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (186, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T14:57:49.083', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (187, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T14:57:49.083', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (188, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T14:58:05.807', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (189, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T14:58:05.810', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (190, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T14:58:05.820', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (191, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T14:58:05.823', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (192, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T14:58:05.823', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (193, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T14:58:05.823', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (194, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T14:58:05.827', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (195, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T14:58:05.827', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (196, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T14:58:19.817', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (197, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T14:58:19.817', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (198, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T14:58:19.820', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (199, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T14:58:19.820', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (200, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T14:58:19.820', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (201, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T14:58:19.823', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (202, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T14:58:19.823', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (203, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T14:58:19.823', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (204, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:02:27.343', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (205, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:02:27.343', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (206, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:02:27.343', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (207, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:02:27.347', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (208, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:02:27.347', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (209, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:02:27.347', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (210, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:02:27.350', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (211, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:02:27.350', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (212, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:07:22.260', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (213, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:07:22.263', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (214, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:07:22.267', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (215, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:07:22.267', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (216, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:07:22.267', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (217, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:07:22.270', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (218, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:07:22.270', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (219, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:07:22.270', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (220, 1, N'UPDATE', N'3008', 1805000, N'Test sürüşü + Araç incelemesi', N'2026-12-17T15:32:38.250', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (221, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:32:47.423', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (222, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:32:47.423', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (223, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:32:47.443', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (224, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:32:47.443', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (225, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:32:47.447', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (226, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:32:47.447', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (227, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:32:47.450', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (228, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:32:47.450', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (229, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:33:01.427', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (230, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:33:01.427', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (231, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:33:01.430', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (232, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:33:01.430', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (233, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:33:01.430', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (234, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:33:01.430', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (235, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:33:01.433', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (236, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:33:01.437', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (237, 1, N'UPDATE', N'3008', 1805000, N'Kapora alındı araç satılacak.', N'2026-12-17T15:34:06.523', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (238, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:35:23.250', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (239, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:35:23.253', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (240, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:35:23.257', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (241, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:35:23.257', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (242, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:35:23.257', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (243, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:35:23.260', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (244, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:35:23.260', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (245, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:35:23.260', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (246, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:43:45.030', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (247, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:43:45.033', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (248, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:43:45.037', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (249, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:43:45.037', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (250, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:43:45.037', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (251, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:43:45.040', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (252, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:43:45.040', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (253, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:43:45.043', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (254, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-17T15:43:48.543', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (255, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-17T15:43:48.547', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (256, 19, N'UPDATE', N'Formentor VZ', 4350000, N'Randevu Yok', N'2026-12-17T15:43:48.547', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (257, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-17T15:43:48.547', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (258, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T15:43:48.547', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (259, 27, N'UPDATE', N'520i', 4200000, N'Randevu Yok', N'2026-12-17T15:43:48.550', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (260, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-17T15:43:48.550', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (261, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-17T15:43:48.550', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (266, NULL, N'DELETE', N'508', 1860000, N'Randevu Yok', N'2026-12-17T16:44:09.780', N'Arac ilani silindi (Eski Satis_id=11)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (267, NULL, N'SATIS', N'508', 1860000, N'Randevu Yok', N'2026-12-17T16:44:09.780', N'Arac satildi - ilan kaldirildi (Eski Satis_id=11)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (270, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T23:12:57.853', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (271, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-17T23:12:57.950', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (284, 41, N'UPDATE', N'Cruze 1.6 LS Plus', 710000, N'Randevu Yok', N'2026-12-18T03:31:14.893', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (285, 34, N'UPDATE', N'Scala', 2410000, N'Randevu Yok', N'2026-12-18T03:31:14.893', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (286, 27, N'UPDATE', N'520i', 4185000, N'Randevu Yok', N'2026-12-18T03:31:14.893', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (287, 19, N'UPDATE', N'Formentor VZ', 4335000, N'Randevu Yok', N'2026-12-18T03:31:14.893', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (288, 9, N'UPDATE', N'Courier', 530000, N'Randevu Yok', N'2026-12-18T03:31:14.893', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (289, 2, N'UPDATE', N'Cruze', 595000, N'Randevu Yok', N'2026-12-18T03:31:14.893', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (290, 51, N'INSERT', N'Astra K', 620000, N'Randevu Yok', N'2026-12-18T03:31:14.923', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (291, 52, N'INSERT', N'430i Gran Coupe', 2850000, N'Randevu Yok', N'2026-12-18T03:31:14.923', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (292, 53, N'INSERT', N'Insignia B1 2.0 T GSi', 980000, N'Randevu Yok', N'2026-12-18T03:31:14.923', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (293, 54, N'INSERT', N'S90 (yeni kasa)', 2950000, N'Randevu Yok', N'2026-12-18T03:31:14.923', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (294, 55, N'INSERT', N'Yaris GR', 1850000, N'Özel sipariş', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (295, 56, N'INSERT', N'M5 G90', 6500000, N'Özel sipariş', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (296, NULL, N'INSERT', N'Passat B8 1.4 TSI Highline DSG', 1150000, N'Randevu Yok', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (297, 58, N'INSERT', N'5008 1.2 Hybrid GT', 1450000, N'Randevu Yok', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (298, 59, N'INSERT', N'Ioniq 3', 1750000, N'Randevu Yok', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (299, 60, N'INSERT', N'Ioniq 5', 1650000, N'Randevu Yok', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (300, 61, N'INSERT', N'Ioniq 6', 1850000, N'Randevu Yok', N'2026-12-18T03:31:14.927', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (301, 49, N'UPDATE', N'Ford Courier 1.5 TDCi Titanium', 115000, N'Randevu Yok', N'2026-12-18T14:34:25.437', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (302, 61, N'UPDATE', N'Ioniq 6', 1850000, N'Randevu Yok', N'2026-12-18T14:34:37.343', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (303, 60, N'UPDATE', N'Ioniq 5', 1650000, N'Randevu Yok', N'2026-12-18T14:34:55.090', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (304, 59, N'UPDATE', N'Ioniq 3', 1750000, N'Randevu Yok', N'2026-12-18T14:35:04.717', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (305, 58, N'UPDATE', N'5008 1.2 Hybrid GT', 1450000, N'Randevu Yok', N'2026-12-18T14:35:28.107', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (306, 58, N'UPDATE', N'5008 1.2 Hybrid GT', 1450000, N'Randevu Yok', N'2026-12-18T14:35:46.420', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (307, NULL, N'DELETE', N'Passat B8 1.4 TSI Highline DSG', 1150000, N'Randevu Yok', N'2026-12-18T14:36:03.590', N'Arac ilani silindi (Eski Satis_id=57)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (308, NULL, N'SATIS', N'Passat B8 1.4 TSI Highline DSG', 1150000, N'Randevu Yok', N'2026-12-18T14:36:03.590', N'Arac satildi - ilan kaldirildi (Eski Satis_id=57)');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (309, 56, N'UPDATE', N'M5 G90', 6500000, N'Özel sipariş', N'2026-12-18T14:36:18.777', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (310, 55, N'UPDATE', N'Yaris GR', 1850000, N'Özel sipariş', N'2026-12-18T14:36:31.117', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (311, 54, N'UPDATE', N'S90 (yeni kasa)', 2950000, N'Randevu Yok', N'2026-12-18T14:36:48.163', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (312, 62, N'INSERT', N'C-Elysee', 685000, N'Randevu Yok', N'2026-12-18T14:51:05.697', N'Yeni arac ilani eklendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (313, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-18T14:51:09.597', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (314, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-18T14:51:09.720', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (315, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-18T14:51:09.723', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (316, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-18T14:51:09.727', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (317, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-18T14:51:09.727', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (318, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-18T14:51:09.730', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (319, 62, N'UPDATE', N'C-Elysee', 685000, N'Randevu Yok', N'2026-12-18T14:51:30.520', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (320, 62, N'UPDATE', N'C-Elysee', 685000, N'Randevu Yok', N'2026-12-18T14:51:30.570', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (321, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-18T14:51:31.563', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (322, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-18T14:51:31.563', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (323, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-18T14:51:31.567', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (324, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-18T14:51:31.570', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (325, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-18T14:51:31.570', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (326, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-18T14:51:31.577', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (327, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-18T14:51:40.200', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (328, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-18T14:51:40.203', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (329, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-18T14:51:40.207', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (330, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-18T14:51:40.207', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (331, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-18T14:51:40.210', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (332, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-18T14:51:40.210', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (333, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-18T14:51:50.383', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (334, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-18T14:51:50.383', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (335, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-18T14:51:50.387', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (336, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-18T14:51:50.390', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (337, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-18T14:51:50.390', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (338, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-18T14:51:50.390', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (339, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-20T18:54:28.257', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (340, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-20T18:54:28.263', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (341, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-20T18:54:28.263', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (342, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-20T18:54:28.263', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (343, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-20T18:54:28.267', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (344, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-20T18:54:28.267', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (345, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-20T18:54:37.380', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (346, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-20T18:54:37.380', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (347, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-20T18:54:37.380', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (348, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-20T18:54:37.383', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (349, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-20T18:54:37.383', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (350, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-20T18:54:37.383', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (351, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'Randevu Yok', N'2026-12-21T15:28:33.780', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (352, 47, N'UPDATE', N'Caddy 2.0 TDI Comfort', 985000, N'Randevu Yok', N'2026-12-21T15:28:33.790', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (353, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-21T15:45:07.330', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (354, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-21T15:45:07.360', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (355, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-21T15:45:07.360', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (356, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-21T15:45:07.363', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (357, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-21T15:45:07.363', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (358, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-21T15:45:07.363', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (359, 28, N'UPDATE', N'Mokka', 1620000, N'Randevu Yok', N'2026-12-21T15:45:13.313', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (360, 23, N'UPDATE', N'Tiguan', 2750000, N'Sıfır araç test ve paket bilgisi', N'2026-12-21T15:45:13.313', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (361, 29, N'UPDATE', N'Q5', 4650000, N'Randevu Yok', N'2026-12-21T15:45:13.317', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (362, 6, N'UPDATE', N'RS6 Avant', 16500000, N'Özel sipariş', N'2026-12-21T15:45:13.317', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (363, 26, N'UPDATE', N'Austral', 2180000, N'Randevu Yok', N'2026-12-21T15:45:13.317', N'Mevcut arac ilani guncellendi');
INSERT INTO [dbo].[Arac_Satis_Log] ([Log_Id], [Satis_id], [Islem_Tipi], [Arac_Model], [Arac_Fiyat], [Randevulu], [Islem_Tarihi], [Aciklama]) VALUES (364, 33, N'UPDATE', N'T10F', 2400000, N'Randevu Yok', N'2026-12-21T15:45:13.320', N'Mevcut arac ilani guncellendi');
GO
SET IDENTITY_INSERT [dbo].[Arac_Satis_Log] OFF
GO
-- Takas_Teklifleri : 39 satir
SET IDENTITY_INSERT [dbo].[Takas_Teklifleri] ON
GO
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (9, 35, NULL, N'Alperen Yıldız', N'0531 642 19 82', N'Fiat Egea 1.3 MultiJet Urban', 2021, 68000, N'Üste Para', 175000, N'Beklemede', N'2026-12-14', N'İlk sahibinden hatasız');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (10, 38, NULL, N'Oğuzhan Öztürk', N'0542 781 45 90', N'Ford Focus 1.5 TDCi Titanium', 2017, 141000, N'Üste Para', 130000, N'Beklemede', N'2026-12-14', N'Ağır bakımları yeni yapılmış');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (11, 26, NULL, N'Eren Kılıç', N'0536 912 34 77', N'Honda Civic 1.6 i-VTEC Elegance', 2016, 112000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'LPG uyumlu, temiz aile aracı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (12, 27, NULL, N'Berkay Aksoy', N'0507 338 91 24', N'Hyundai i20 1.4 MPI Style', 2020, 54000, N'Üste Para', 210000, N'Onaylandi', N'2026-12-14', N'Ekspertiz raporu mevcut');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (13, 1, NULL, N'Ceren Bulut', N'0545 809 11 63', N'Opel Corsa 1.2 Edition', 2021, 47500, N'Üste Para', 190000, N'Beklemede', N'2026-12-14', N'Düşük kilometreli şehir içi aracı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (14, 13, NULL, N'Tolga Güneş', N'0534 225 78 14', N'Volkswagen Passat 1.6 TDI Trend', 2016, 189000, N'Kafa Kafaya', 0, N'Reddedildi', N'2026-12-14', N'Kilometre yüksek bulunduğu için reddedildi');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (15, 23, NULL, N'Melis Karaca', N'0543 667 89 02', N'Renault Clio 1.0 TCe Touch', 2022, 39000, N'Üste Para', 165000, N'Beklemede', N'2026-12-14', N'Değişensiz, 1 parça lokal boyalı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (16, 19, NULL, N'Serkan Taş', N'0539 440 52 18', N'Skoda Octavia 1.6 TDI Optimal', 2018, 129000, N'Üste Para', 110000, N'Onaylandi', N'2026-12-14', N'Şanzıman ve kavrama kontrol edildi');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (17, 8, NULL, N'Yusuf Korkmaz', N'0552 813 27 95', N'Seat Leon 1.4 TSI FR', 2017, 108000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'Sunroof ve LED paketli');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (19, 21, NULL, N'Onur Polat', N'0546 129 84 50', N'Opel Astra K 1.6 CDTI Dynamic', 2017, 137000, N'Üste Para', 125000, N'Beklemede', N'2026-12-14', N'Zincir sesi yok, bakımlı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (20, 28, NULL, N'İrem Özkan', N'0537 702 15 49', N'Toyota Yaris 1.5 Dream', 2020, 58000, N'Üste Para', 180000, N'Onaylandi', N'2026-12-14', N'Yetkili servis bakımlı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (21, 14, NULL, N'Furkan Doğan', N'0505 489 73 11', N'BMW 320i ED Sport Line', 2014, 168000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'Soğutma sistemi revize edilmiş');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (22, 9, NULL, N'Sinem Avcı', N'0541 930 26 84', N'Nissan Qashqai 1.5 dCi Tekna', 2016, 154000, N'Üste Para', 135000, N'Beklemede', N'2026-12-14', N'Cam tavanlı, sağ kapı boyalı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (23, 29, NULL, N'Batuhan Yavuz', N'0532 574 90 12', N'Audi A3 Sedan 1.6 TDI Sport', 2016, 146000, N'Kafa Kafaya', 0, N'Onaylandi', N'2026-12-14', N'Mekatronik bakımı faturalı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (24, 34, NULL, N'Dilara Tekin', N'0544 318 65 29', N'Kia Ceed 1.6 CRDi Concept Plus', 2017, 121000, N'Üste Para', 145000, N'Beklemede', N'2026-12-14', N'Otomatik şanzıman sorunsuz');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (25, 10, NULL, N'Kerem Sönmez', N'0535 841 09 73', N'Ford Fiesta 1.5 TDCi Trend', 2018, 102000, N'Üste Para', 220000, N'Beklemede', N'2026-12-14', N'Yakıt ekonomisi yüksek, temiz');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (26, 2, NULL, N'Nazlı Çetin', N'0553 267 48 15', N'Mazda 3 1.5 Skyactiv-G Motion', 2016, 98000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'Atmosferik motor, masrafsız');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (28, 18, NULL, N'Ece Akın', N'0542 153 87 60', N'Citroen C3 1.2 PureTech Feel', 2021, 49000, N'Üste Para', 195000, N'Beklemede', N'2026-12-14', N'Tek elden kullanılmış');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (29, 36, NULL, N'Tarık Özer', N'0531 782 54 91', N'Opel Mokka 1.6 CDTI Enjoy', 2016, 139000, N'Üste Para', 150000, N'Beklemede', N'2026-12-14', N'4 lastik sıfır takılmış');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (30, 39, NULL, N'Aslı Şimşek', N'0545 409 18 27', N'Volkswagen Polo 1.0 TSI Comfort', 2019, 76000, N'Üste Para', 170000, N'Onaylandi', N'2026-12-14', N'Hatasız boyasız');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (32, 17, NULL, N'Meltem Güler', N'0506 894 12 35', N'Hyundai Elantra 1.6 D-CVVT Tune', 2017, 114000, N'Üste Para', 140000, N'Beklemede', N'2026-12-14', N'Bagaj kapağı lokal boyalı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (39, 33, NULL, N'Volkan Kılınç', N'0537 194 56 89', N'Ford Mondeo 1.5 EcoBoost Style', 2016, 132000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'D segment geniş aile aracı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (40, 6, NULL, N'Pelin Dinç', N'0541 563 92 47', N'Renault Kadjar 1.5 dCi Icon', 2017, 126000, N'Üste Para', 115000, N'Onaylandi', N'2026-12-14', N'Panoramik cam tavanlı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (41, 12, NULL, N'Samet Bayraktar', N'0532 908 31 64', N'Volkswagen Jetta 1.6 TDI Comfort', 2015, 167000, N'Üste Para', 145000, N'Beklemede', N'2026-12-14', N'Tramer 4.500 TL');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (42, 16, NULL, N'Tuğçe Duran', N'0544 741 85 10', N'Toyota Auris 1.6 Advance', 2016, 109000, N'Üste Para', 150000, N'Beklemede', N'2026-12-14', N'Geri görüş kameralı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (43, 35, NULL, N'Enes Bozkurt', N'0535 326 49 88', N'Seat Ibiza 1.0 EcoTSI Style', 2020, 64000, N'Üste Para', 175000, N'Beklemede', N'2026-12-14', N'Düşük yakıt tüketimli');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (44, 38, NULL, N'Cansu Mutlu', N'0554 680 17 32', N'Citroen C4 1.5 BlueHDi Feel Bold', 2021, 59000, N'Kafa Kafaya', 0, N'Onaylandi', N'2026-12-14', N'EAT8 tam otomatik');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (45, 26, NULL, N'Murat Alkan', N'0538 452 90 71', N'Opel Meriva 1.3 CDTI Enjoy', 2014, 156000, N'Üste Para', 240000, N'Beklemede', N'2026-12-14', N'Kapılar ters açılır kasa');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (46, 27, NULL, N'Elif Sağlam', N'0542 879 23 56', N'Hyundai Tucson 1.6 GDI Elite', 2017, 119000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'4x2 benzinli, temiz');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (47, 1, NULL, N'Koray Önal', N'0531 235 68 94', N'Peugeot 407 1.6 HDi Executive', 2010, 198000, N'Üste Para', 290000, N'Reddedildi', N'2026-12-14', N'Masraflı görüldüğü için reddedildi');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (48, 13, NULL, N'Şeyma Yüksel', N'0545 914 37 08', N'Kia Sportage 1.6 GDI Concept', 2016, 128000, N'Üste Para', 125000, N'Beklemede', N'2026-12-14', N'Cam tavanlı, bakımlı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (49, 23, NULL, N'Cihat Güçlü', N'0536 783 51 20', N'Ford Kuga 1.5 TDCi Titanium', 2018, 117000, N'Kafa Kafaya', 0, N'Onaylandi', N'2026-12-14', N'Anahtarsız giriş ve çalıştırma');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (50, 19, NULL, N'Bahar Korkut', N'0507 519 84 62', N'Renault Talisman 1.6 dCi Icon', 2017, 138000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'4Control arka aks yönlendirmeli');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (51, 8, NULL, N'Levent Karahan', N'0533 940 16 75', N'Mercedes C180 AMG 1.6', 2013, 174000, N'Kafa Kafaya', 0, N'Beklemede', N'2026-12-14', N'Kompresör değil turbo motorlu');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (53, 21, NULL, N'Orhan Sezer', N'0539 281 47 93', N'Opel Grandland X 1.5 BlueHDi', 2019, 96000, N'Kafa Kafaya', 0, N'Onaylandi', N'2026-12-14', N'Şerit takip ve çarpışma önleyici');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (54, 28, NULL, N'Derya Özdemir', N'0552 746 30 18', N'Nissan Micra 1.2 Street', 2016, 89000, N'Üste Para', 245000, N'Beklemede', N'2026-12-14', N'Otomatik vites, bayan doktordan');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (55, 14, NULL, N'Tolunay Baş', N'0530 417 95 62', N'Volkswagen Tiguan 1.4 TSI Trend', 2015, 144000, N'Üste Para', 110000, N'Beklemede', N'2026-12-14', N'Çift kavraması kontrol edildi');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (56, 9, NULL, N'Sıla Aktaş', N'0546 358 72 40', N'Skoda Fabia 1.0 TSI Style', 2020, 57000, N'Üste Para', 185000, N'Beklemede', N'2026-12-14', N'Apple CarPlay ekranlı');
INSERT INTO [dbo].[Takas_Teklifleri] ([Takas_ID], [Takas_Istenen_Arac_ID], [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon], [Musteri_Arac_Bilgisi], [Musteri_Arac_Yil], [Musteri_Arac_KM], [Teklif_Turu], [Uste_Verilen_Fiyat], [Teklif_Durumu], [Teklif_Tarihi], [Aciklama]) VALUES (57, 29, NULL, N'Cemil Vural', N'0537 829 14 06', N'Chevrolet Captiva 2.0 D LTZ', 2012, 187000, N'Üste Para', 195000, N'Reddedildi', N'2026-12-14', N'7 kişilik SUV, vergi dilimi yüksek');
GO
SET IDENTITY_INSERT [dbo].[Takas_Teklifleri] OFF
GO

-- ===================== VIEWS =====================
/****** Object:  View [dbo].[VW_Arac_Detay_Katalog]    Script Date: 21.12.2026 16:17:09 ******/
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
/****** Object:  View [dbo].[vw_Arac_Hareket_Ozet]    Script Date: 21.12.2026 16:17:09 ******/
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
/****** Object:  View [dbo].[vw_Arac_Satis_Detay]    Script Date: 21.12.2026 16:17:09 ******/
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
/****** Object:  View [dbo].[VW_En_Cok_Randevu_Alan_Musteriler]    Script Date: 21.12.2026 16:17:09 ******/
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
/****** Object:  View [dbo].[VW_En_Pahali_Araclar]    Script Date: 21.12.2026 16:17:09 ******/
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
/****** Object:  View [dbo].[VW_Sube_Satis_Ozeti]    Script Date: 21.12.2026 16:17:09 ******/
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
/****** Object:  View [dbo].[VW_Takas_Teklifleri_Detay]    Script Date: 21.12.2026 16:17:09 ******/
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

-- ===================== STORED PROCEDURES =====================
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Delete]
    @cekis_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Cekis_Tipi] WHERE [cekis_id] = @cekis_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Insert]
    @Arac_cekis nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Cekis_Tipi] ([Arac_cekis]) VALUES (@Arac_cekis); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Cekis_Tipi_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Cekis_Tipi_Update]
    @cekis_id int, @Arac_cekis nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Cekis_Tipi] SET [Arac_cekis] = @Arac_cekis WHERE [cekis_id] = @cekis_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Delete]
    @Durum_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Durum] WHERE [Durum_id] = @Durum_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Insert]
    @Arac_Durum nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Durum] ([Arac_Durum]) VALUES (@Arac_Durum); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Select]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Durum_id], [Arac_Durum] FROM [dbo].[Arac_Durum] ORDER BY [Arac_Durum]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Durum_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Durum_Update]
    @Durum_id int, @Arac_Durum nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Durum] SET [Arac_Durum] = @Arac_Durum WHERE [Durum_id] = @Durum_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hareket_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Hasar_Delete]
    @Hasar_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Hasar] WHERE [Hasar_id] = @Hasar_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_GetBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Insert]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectDetayListe]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectListe]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_SelectSorguBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_Update]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_UpsertManuel]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Hasar_UpsertSifirKm]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Delete]
    @Karoseri_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Karoseri] WHERE [Karoseri_id] = @Karoseri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Insert]
    @Karoseri_tip nvarchar(40)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Karoseri] ([Karoseri_tip]) VALUES (@Karoseri_tip); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Select]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Karoseri_id], [Karoseri_tip] FROM [dbo].[Arac_Karoseri] ORDER BY [Karoseri_tip]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Karoseri_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Karoseri_Update]
    @Karoseri_id int, @Karoseri_tip nvarchar(40)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Karoseri] SET [Karoseri_tip] = @Karoseri_tip WHERE [Karoseri_id] = @Karoseri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Delete]
    @Kimden_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Kimden] WHERE [Kimden_id] = @Kimden_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Insert]
    @Kimden nvarchar(30)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Kimden] ([Kimden]) VALUES (@Kimden); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Select]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Kimden_id], [Kimden] FROM [dbo].[Arac_Kimden] ORDER BY [Kimden]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Kimden_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Kimden_Update]
    @Kimden_id int, @Kimden nvarchar(30)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Kimden] SET [Kimden] = @Kimden WHERE [Kimden_id] = @Kimden_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Delete]
    @Marka_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Marka] WHERE [Marka_id] = @Marka_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Insert]
    @MarkaAdi nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Marka] ([MarkaAdi]) VALUES (@MarkaAdi); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Select]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Marka_id], [MarkaAdi] FROM [dbo].[Arac_Marka] ORDER BY [MarkaAdi]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Marka_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Marka_Update]
    @Marka_id int, @MarkaAdi nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Marka] SET [MarkaAdi] = @MarkaAdi WHERE [Marka_id] = @Marka_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Delete]
    @mensei_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Mensei] WHERE [mensei_id] = @mensei_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Insert]
    @mensei nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Mensei] ([mensei]) VALUES (@mensei); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Select]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Select]
AS BEGIN SET NOCOUNT ON; SELECT [mensei_id], [mensei] FROM [dbo].[Arac_Mensei] ORDER BY [mensei]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Mensei_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Mensei_Update]
    @mensei_id int, @mensei nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Mensei] SET [mensei] = @mensei WHERE [mensei_id] = @mensei_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Delete]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Insert]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_SelectBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Update]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Plaka_Upsert]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Count]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Delete]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_DeleteById]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_DeleteBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Arac_Randevu_DeleteBySatisId @Satis_id INT
AS BEGIN SET NOCOUNT ON; DELETE FROM dbo.Arac_Randevu WHERE Satis_id=@Satis_id; END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_GetById]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_GetSatisIdById]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Insert]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_InsertDetay]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectAll]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectById]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_SelectDetay]    Script Date: 21.12.2026 16:19:16 ******/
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
        ar.Satis_id,
        ISNULL(m.Musteri_Ad_Soyad, ar.Musteri_Ad_Soyad) AS Musteri_Ad_Soyad,
        ISNULL(mrk.MarkaAdi, ar.Arac_Marka) AS Marka,
        ISNULL(s.Arac_Model, ar.Arac_Model) AS Model,
        ISNULL(s.Arac_Yil, ar.Arac_Yil) AS Yil,
        ar.Randevu_Notu,
        ISNULL(m.Musteri_Telefon, ar.Iletisim_No) AS Iletisim_No,
        ar.Randevu_Tarihi,
        ar.Musteri_id
    FROM dbo.Arac_Randevu ar
    LEFT JOIN dbo.Musteri m ON m.Musteri_id = ar.Musteri_id
    LEFT JOIN dbo.Arac_Satis s ON s.Satis_id = ar.Satis_id
    LEFT JOIN dbo.Arac_Marka mrk ON mrk.Marka_id = s.Arac_Marka
    ORDER BY ar.Arac_Randevu_id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_Update]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_UpdateBySatisId]    Script Date: 21.12.2026 16:19:16 ******/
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
    SET Musteri_id = ISNULL(@Musteri_id, Musteri_id),
        Randevu_Notu = ISNULL(@Randevu_Notu, Randevu_Notu),
        Randevu_Tarihi = ISNULL(@Randevu_Tarihi, Randevu_Tarihi),
        Musteri_Ad_Soyad = ISNULL(@Musteri_Ad_Soyad, Musteri_Ad_Soyad),
        Iletisim_No = ISNULL(@Iletisim_No, Iletisim_No),
        Arac_Marka = ISNULL(@Arac_Marka, Arac_Marka),
        Arac_Model = ISNULL(@Arac_Model, Arac_Model),
        Arac_Yil = ISNULL(@Arac_Yil, Arac_Yil)
    WHERE Satis_id = @Satis_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_UpdateDetay]    Script Date: 21.12.2026 16:19:16 ******/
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
        Musteri_id = ISNULL(@Musteri_id, Musteri_id),
        Randevu_Notu = ISNULL(@Randevu_Notu, Randevu_Notu),
        Randevu_Tarihi = ISNULL(@Randevu_Tarihi, Randevu_Tarihi),
        Musteri_Ad_Soyad = ISNULL(@Musteri_Ad_Soyad, Musteri_Ad_Soyad),
        Iletisim_No = ISNULL(@Iletisim_No, Iletisim_No),
        Arac_Marka = ISNULL(@Arac_Marka, Arac_Marka),
        Arac_Model = ISNULL(@Arac_Model, Arac_Model),
        Arac_Yil = ISNULL(@Arac_Yil, Arac_Yil)
    WHERE Arac_Randevu_id = @Arac_Randevu_id;
END
GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Randevu_UygunIlanlar]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Delete]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Delete]
    @Renk_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Renk] WHERE [Renk_id] = @Renk_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Insert]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Insert]
    @Arac_Renk nvarchar(50)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Renk] ([Arac_Renk]) VALUES (@Arac_Renk); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Select]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Renk_id], [Arac_Renk] FROM [dbo].[Arac_Renk] ORDER BY [Arac_Renk]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Renk_Update]    Script Date: 21.12.2026 16:19:16 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Renk_Update]
    @Renk_id int, @Arac_Renk nvarchar(50)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Renk] SET [Arac_Renk] = @Arac_Renk WHERE [Renk_id] = @Renk_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Count]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Delete]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_DeleteCascade]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Detay_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_GetKilometreById]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_GetTakasDurumById]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Insert]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Delete]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Insert]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Log_Update]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_MarkaOzet]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SatildiYap]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Select]    Script Date: 21.12.2026 16:19:16 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectById]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectDetay]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectDetayById]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectIlanBasliklari]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectOzet]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectRandevusuz]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_SelectSifirKm]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_TumIlanlar_Select]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_Update]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_UpdateHasarKaydi]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Satis_UpdateRandevuDurum]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Delete]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Delete]
    @Takas_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Takas] WHERE [Takas_id] = @Takas_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Insert]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Insert]
    @Takas nvarchar(6)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Takas] ([Takas]) VALUES (@Takas); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Select]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Takas_id], [Takas] FROM [dbo].[Arac_Takas] ORDER BY [Takas]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Takas_Update]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Takas_Update]
    @Takas_id int, @Takas nvarchar(6)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Takas] SET [Takas] = @Takas WHERE [Takas_id] = @Takas_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Delete]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Delete]
    @Vites_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Vites] WHERE [Vites_id] = @Vites_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Insert]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Insert]
    @Vites_tipi nvarchar(40)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Vites] ([Vites_tipi]) VALUES (@Vites_tipi); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Select]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Vites_id], [Vites_tipi] FROM [dbo].[Arac_Vites] ORDER BY [Vites_tipi]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Vites_Update]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Vites_Update]
    @Vites_id int, @Vites_tipi nvarchar(40)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Vites] SET [Vites_tipi] = @Vites_tipi WHERE [Vites_id] = @Vites_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Delete]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Delete]
    @Yakit_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Arac_Yakit_Tipi] WHERE [Yakit_id] = @Yakit_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Insert]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Insert]
    @Yakit_turu nvarchar(30)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Arac_Yakit_Tipi] ([Yakit_turu]) VALUES (@Yakit_turu); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Select]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Yakit_id], [Yakit_turu] FROM [dbo].[Arac_Yakit_Tipi] ORDER BY [Yakit_turu]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Arac_Yakit_Tipi_Update]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Arac_Yakit_Tipi_Update]
    @Yakit_id int, @Yakit_turu nvarchar(30)
AS BEGIN SET NOCOUNT ON; UPDATE [dbo].[Arac_Yakit_Tipi] SET [Yakit_turu] = @Yakit_turu WHERE [Yakit_id] = @Yakit_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Dashboard_Ozet]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Kolon_VarMi]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Lookup_Select]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Delete]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Musteri_Delete]
    @Musteri_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Musteri] WHERE [Musteri_id] = @Musteri_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_GetOrCreate]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Insert]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Musteri_Insert]
    @Musteri_Ad_Soyad nvarchar(100),
    @Musteri_Telefon nvarchar(20) = NULL
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Musteri] ([Musteri_Ad_Soyad], [Musteri_Telefon]) VALUES (@Musteri_Ad_Soyad, @Musteri_Telefon); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Select]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Musteri_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Musteri_id], [Musteri_Ad_Soyad], [Musteri_Telefon] FROM [dbo].[Musteri] ORDER BY [Musteri_Ad_Soyad]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Tablosu_Bul]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Musteri_Update]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Delete]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Randevular_GetNextId]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Insert]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Select]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Randevular_Update]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnCokIlaniOlanArac]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnCokSatilanArac]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnCokTakasIstenenArac]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnPahaliArac]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_EnUcuzArac]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_KaroseriModelEnAz]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_KaroseriModelEnCok]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaAzSatan]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaCokSatan]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaEnAzBulunan]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_MarkaEnCokBulunan]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Rapor_TramerTutariEnYuksek]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Delete]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Subeler_Delete]
    @Sube_id int
AS BEGIN SET NOCOUNT ON; DELETE FROM [dbo].[Subeler] WHERE [Sube_id] = @Sube_id; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Insert]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[sp_Subeler_Insert]
    @Sube_adi nvarchar(60),
    @Sube_iletisim nvarchar(60)
AS BEGIN SET NOCOUNT ON; INSERT INTO [dbo].[Subeler] ([Sube_adi], [Sube_iletisim]) VALUES (@Sube_adi, @Sube_iletisim); SELECT SCOPE_IDENTITY() AS NewId; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Select]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[sp_Subeler_Select]
AS BEGIN SET NOCOUNT ON; SELECT [Sube_id], [Sube_adi], [Sube_iletisim] FROM [dbo].[Subeler] ORDER BY [Sube_adi]; END

GO
/****** Object:  StoredProcedure [dbo].[sp_Subeler_Update]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Delete]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Insert]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_OnaylaVeAktar]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Select]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_SelectLastId]    Script Date: 21.12.2026 16:19:17 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE dbo.sp_Takas_SelectLastId
AS BEGIN SET NOCOUNT ON; SELECT TOP 1 Takas_ID FROM dbo.Takas_Teklifleri ORDER BY Takas_ID DESC; END
GO
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Delete]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_GetLastId]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Insert]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Select]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Teklifleri_Update]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  StoredProcedure [dbo].[sp_Takas_Update]    Script Date: 21.12.2026 16:19:17 ******/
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

-- ===================== TRIGGERLAR =====================
/****** Object:  Trigger [dbo].[trg_Arac_Hasar_Senkronize]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  Trigger [dbo].[trg_Arac_Satis_Log]    Script Date: 21.12.2026 16:19:17 ******/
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
/****** Object:  Trigger [dbo].[trg_Arac_Randevu_Delete]    Script Date: 21.12.2026 16:19:18 ******/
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
/****** Object:  Trigger [dbo].[trg_Arac_Randevu_Insert]    Script Date: 21.12.2026 16:19:18 ******/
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
