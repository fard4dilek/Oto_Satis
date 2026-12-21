# OtoSatis - Galeri Otomasyonu

OtoSatis; araç ilanı, hasar kaydı, randevu, takas teklifi ve satış işlemlerini tek ekranda yöneten C# WinForms + SQL Server otomasyonudur.

## Kurulum (GitHub'dan indiren için)

1. SQL Server Management Studio'yu açın.
2. `otosatis_son.sql` dosyasını çalıştırın.
   - Script `Oto_Satis` veritabanını oluşturur.
   - Tabloları, view'ları, stored procedure'leri, trigger'ları ve örnek/reference verileri yükler.
3. Visual Studio ile `proje dosyaları/Otosatis_Proje.sln` dosyasını açın (yeni VS sürümleri `.slnx` dosyasını da açabilir).
4. SQL Server örneğiniz `localhost\SQLEXPRESS` değilse `App.config` içindeki `Data Source=` değerini kendi sunucunuza göre düzenleyin.
   - Varsayılan: `Data Source=localhost\SQLEXPRESS;Initial Catalog=Oto_Satis;Integrated Security=True`
5. Projeyi derleyip çalıştırın (F5).

## Proje yapısı

- `Form1.cs` / `Form2.cs`: Arayüz ve tüm işlemler.
- `App.config`: Bağlantı cümlesi (`Oto_SatisConnectionString`).
- `otosatis_son.sql`: Veritabanının tam kurulum scripti.
- `StoredProcedures/`, `Views/`, `Triggerlar/`: SQL nesnelerinin ayrı dosyaları.
- `diyagram.png`: Veritabanı diyagramı.

## Not

Uygulamadaki tüm veritabanı erişimleri `dbo.sp_*` stored procedure'leri üzerinden yapılır. Doğrudan inline SQL kullanılmaz.
