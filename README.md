OtoSatis - Galeri Otomasyonu

OtoSatis, bir oto galerinin kullanabilecegi sekilde tasarlanmis olup, gunluk hayatta galericinin yapabilecegi tum islemlerin kaydini yapan bir otomasyondur. Sistem uzerinden arac ilani eklenebilir, hasar kaydi girilebilir, musteri randevusu olusturulabilir, kayitlar goruntulenebilir ve takas teklifleri yonetilebilir. Veri Tabani Yonetim Sistemleri dersi final projesi olarak SQL Server ile C# (.NET Framework) kullanilarak hazirlanmistir.

Ozellikler

1. Ilan Yonetimi: Arac ilani ekleme, silme, guncelleme ve stok durumu takibi.
2. Hasar Kaydi Sorgulama: Araclara ait ekspertiz ve tramer kayitlarinin eklenmesi ve guncellenmesi.
3. Randevu Yonetimi: Musteriler icin arac gorme randevusu olusturma ve durum takibi.
4. Takas Teklifleri: Mevcut ilanlara gelen kafa kafaya veya uste odemeli takas tekliflerinin kaydi. Onaylanan takaslarda gelen arac otomatik olarak yeni ilan seklinde stoka aktarilir.
5. Islem Kayitlari (Log): Ilanlar uzerindeki ekleme, guncelleme, silme ve onaylanan takas islemleri arka planda otomatik olarak loglanir; bu hareketler uygulama uzerinden takip edilebilir.
6. Arac Plaka Takibi: Ilanlara plaka bilgisi eklenebilir (opsiyonel, elle girilebilir). Plaka bilgisi `Arac_Plaka` tablosundan tutulur ve liste/detay ekranlarinda gosterilir.
7. Satis / Takas / Alim Hareketleri: Ana menuden acilan ekranda alim (ilan ekleme), satis/guncelleme, silme ve takas teklifleri (beklemede/onaylandi/reddedildi) tek tabloda; arac bilgisi, hasar durumu, tramer, plaka, fiyat ve takas ise yerine gelen arac bilgisiyle birlikte goruntulenir.
8. Raporlar Sekmesi: Ana menudeki "Raporlar" ekraninda secilen rapor SP uzerinden okunur ve tek sonuc (TOP 1) gosterilir. Raporlar: en cok satilan arac (marka/model), en pahali arac, en ucuz arac, tramer tutari en yuksek arac, en cok ilani olan arac (marka/model), en cok takas istenen arac. Sonuclarda ID yerine marka/vites/yakit/karoseri/hasar/sube/mensei/takas/kimden/renk/cekis/durum gibi okunabilir alanlar ve arac bilgileri gosterilir.

Veritabani Yapisi (Oto_Satis)

Veritabaninda birbiriyle iliskili 19 is tablosu, Primary Key, Foreign Key, Check ve Default kisitlamalari, view yapilari, CRUD ve is mantigi prosedurleri, indeksler ve otomatik durum guncelleyen triggerlar kullanilmistir.

Ana Tablolar: Arac_Satis, Arac_Hasar, Arac_Randevu, Randevular, Musteri, Subeler, Takas_Teklifleri, Arac_Satis_Log, Arac_Plaka

Referans Tablolari: Arac_Marka, Arac_Vites, Arac_Yakit_Tipi, Arac_Karoseri, Arac_Durum, Arac_Mensei, Arac_Cekis_Tipi, Arac_Renk, Arac_Kimden, Arac_Takas

Viewlar: vw_Arac_Satis_Detay, VW_Arac_Detay_Katalog, VW_En_Pahali_Araclar, VW_En_Cok_Randevu_Alan_Musteriler, VW_Sube_Satis_Ozeti, VW_Takas_Teklifleri_Detay, vw_Arac_Hareket_Ozet

Triggerlar:
- trg_Arac_Randevu_Insert ve trg_Arac_Randevu_Delete: Arac_Randevu tablosuna kayit eklenir yahut silinirse Arac_Satis tablosundaki randevulu alanini otomatik olarak gunceller.
- TRG_Randevular_InsertUpdate ve TRG_Randevular_Delete: Randevular tablosundaki islemlerde Randevu_Alan_Kisi ve Arac_Satis.Randevulu bilgilerini esler.
- trg_Randevu_Durum_Senkronize ve trg_Randevu_Kisi_Doldur: Randevu durumuna gore aracin satis durumunu gunceller ve musteri adini otomatik getirir.
- trg_Randevu_Aciklama_Guncelle: Randevular tablosundaki degisikliklerde Randevulu alaninin diger randevu triggerlari tarafindan yonetilmesini koruyan guvenli tetikleyicidir.
- trg_Arac_Hasar_Senkronize: Arac_Hasar tablosundaki degisiklikleri Arac_Satis.Hasar_Kaydi alani ile senkronize tutar.
- trg_Arac_Satis_Log: Arac_Satis tablosundaki INSERT, UPDATE ve DELETE hareketlerini Arac_Satis_Log tablosuna kaydeder.

Stored Procedure Yapilari: Tablolar icin temel Select, Insert, Update ve Delete prosedurleri ile onaylanan takaslari otomatik ilana donusturen `sp_Takas_OnaylaVeAktar` proseduru yer alir. Uygulamadaki veritabani islemleri de bu stored procedure'ler uzerinden yurutulur. Plaka islemleri icin `sp_Arac_Plaka_*`, hareket ozeti icin `sp_Arac_Hareket_Select`, raporlar icin `sp_Rapor_*` prosedurleri kullanilir.

Indeksler: IX_Arac_Satis_Fiyat, IX_Arac_Satis_Marka, IX_Arac_Satis_Marka_Fiyat, IX_Arac_Satis_Sube_Durum, IX_Arac_Satis_Yil_KM, IX_Musteri_AdSoyad, IX_Randevular_Musteri_Tarih, IX_Randevular_Satis, IX_Arac_Randevu_Satis_id, IX_Takas_Teklifleri_Arac_Teklif, IX_Takas_Teklifleri_Durum_Arac

Kurulum ve Calistirma

1. SSMS uzerinden proje klasorundeki `otosatis_son.sql` scriptini calistirarak Oto_Satis veritabanini, tablolarini ve diger nesnelerini olusturun.
2. C# projesini Visual Studio ile acin ve baglanti cumlesindeki (Server=...;Database=Oto_Satis;...) sunucu adini kendi SQL Server orneginize gore duzenleyin. Varsayilan olarak localhost\SQLEXPRESS ayarlidir.
3. Projeyi derleyip calistirin.

NOT: Veritabani Diyagrami ekte paylasilmistir.
