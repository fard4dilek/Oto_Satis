OtoSatış - Galeri Otomasyonu

OtoSatış, bir oto galerinin kullanabileceği şekilde tasarlanmış olup, günlük hayatta galericinin yapabileceği tüm işlemlerin kaydını yapan bir otomasyondur. Sistem üzerinden araç ilanı eklenebilir, hasar kaydı girilebilir, müşteri randevusu oluşturulabilir, kayıtlar görüntülenebilir ve takas teklifleri yönetilebilir. Veri Tabanı Yönetim Sistemleri dersi final projesi olarak SQL Server ile C# (.NET Framework) kullanılarak hazırlanmıştır.

Özellikler

1. İlan Yönetimi: Araç ilanı ekleme, silme, güncelleme ve stok durumu takibi.
2. Hasar Kaydı Sorgulama: Araçlara ait ekspertiz ve tramer kayıtlarının eklenmesi ve güncellenmesi.
3. Randevu Yönetimi: Müşteriler için araç görme randevusu oluşturma ve durum takibi.
4. Takas Teklifleri: Mevcut ilanlara gelen kafa kafaya veya üste ödemeli takas tekliflerinin kaydı. Onaylanan takaslarda gelen araç otomatik olarak yeni ilan şeklinde stoka aktarılır.
5. İşlem Kayıtları (Log): İlanlar üzerindeki ekleme, güncelleme, silme ve onaylanan takas işlemleri arka planda otomatik olarak loglanır; bu hareketler uygulama üzerinden takip edilebilir.
6. Araç Plaka Takibi: İlanlara plaka bilgisi eklenebilir (opsiyonel, elle girilebilir). Plaka bilgisi `Arac_Plaka` tablosundan tutulur ve liste/detay ekranlarında gösterilir.
7. Satış / Takas / Alım Hareketleri: Ana menüden açılan ekranda alım (ilan ekleme), satış/güncelleme, silme ve takas teklifleri (beklemede/onaylandı/reddedildi) tek tabloda; araç bilgisi, hasar durumu, tramer, plaka, fiyat ve takas ise yerine gelen araç bilgisiyle birlikte görüntülenir.

Veritabanı Yapısı (Oto_Satis)

Veritabanında birbiriyle ilişkili 19 iş tablosu, Primary Key, Foreign Key, Check ve Default kısıtlamaları, view yapıları, CRUD ve iş mantığı prosedürleri, indeksler ve otomatik durum güncelleyen triggerlar kullanılmıştır.

Ana Tablolar: Arac_Satis, Arac_Hasar, Arac_Randevu, Randevular, Musteri, Subeler, Takas_Teklifleri, Arac_Satis_Log, Arac_Plaka

Referans Tabloları: Arac_Marka, Arac_Vites, Arac_Yakit_Tipi, Arac_Karoseri, Arac_Durum, Arac_Mensei, Arac_Cekis_Tipi, Arac_Renk, Arac_Kimden, Arac_Takas

Viewlar: vw_Arac_Satis_Detay, VW_Arac_Detay_Katalog, VW_En_Pahali_Araclar, VW_En_Cok_Randevu_Alan_Musteriler, VW_Sube_Satis_Ozeti, VW_Takas_Teklifleri_Detay, vw_Arac_Hareket_Ozet

Triggerlar:
- trg_Arac_Randevu_Insert ve trg_Arac_Randevu_Delete: Arac_Randevu tablosuna kayıt eklenir yahut silinirse Arac_Satis tablosundaki randevulu alanını otomatik olarak günceller.
- TRG_Randevular_InsertUpdate ve TRG_Randevular_Delete: Randevular tablosundaki işlemlerde Randevu_Alan_Kisi ve Arac_Satis.Randevulu bilgilerini eşler.
- trg_Randevu_Durum_Senkronize ve trg_Randevu_Kisi_Doldur: Randevu durumuna göre aracın satış durumunu günceller ve müşteri adını otomatik getirir.
- trg_Randevu_Aciklama_Guncelle: Randevular tablosundaki değişikliklerde Randevulu alanının diğer randevu triggerları tarafından yönetilmesini koruyan güvenli tetikleyicidir.
- trg_Arac_Hasar_Senkronize: Arac_Hasar tablosundaki değişiklikleri Arac_Satis.Hasar_Kaydi alanı ile senkronize tutar.
- trg_Arac_Satis_Log: Arac_Satis tablosundaki INSERT, UPDATE ve DELETE hareketlerini Arac_Satis_Log tablosuna kaydeder.

Stored Procedure Yapıları: Tablolar için temel Select, Insert, Update ve Delete prosedürleri ile onaylanan takasları otomatik ilana dönüştüren sp_Takas_OnaylaVeAktar prosedürü yer alır. Uygulamadaki veritabanı işlemleri de bu stored procedure'ler üzerinden yürütülür. Plaka işlemleri için `sp_Arac_Plaka_*`, hareket özeti için `sp_Arac_Hareket_Select` kullanılır.

İndeksler: IX_Arac_Satis_Fiyat, IX_Arac_Satis_Marka, IX_Arac_Satis_Marka_Fiyat, IX_Arac_Satis_Sube_Durum, IX_Arac_Satis_Yil_KM, IX_Musteri_AdSoyad, IX_Randevular_Musteri_Tarih, IX_Randevular_Satis, IX_Arac_Randevu_Satis_id, IX_Takas_Teklifleri_Arac_Teklif, IX_Takas_Teklifleri_Durum_Arac

Kurulum ve Çalıştırma

1. SSMS üzerinden proje klasöründeki `otosatis_son.sql` scriptini çalıştırarak Oto_Satis veritabanını, tablolarını ve diğer nesnelerini oluşturun.
2. C# projesini Visual Studio ile açın ve bağlantı cümlesindeki (Server=...;Database=Oto_Satis;...) sunucu adını kendi SQL Server örneğinize göre düzenleyin. Varsayılan olarak localhost\SQLEXPRESS ayarlıdır.
3. Projeyi derleyip çalıştırın.

NOT: Veritabanı Diyagramı ekte paylaşılmıştır.
