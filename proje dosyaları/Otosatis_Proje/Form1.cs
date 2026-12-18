using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Windows.Forms;

namespace Otosatis_Proje
{
    public partial class Form1 : Form
    {
        private readonly Stack<Panel> _g1 = new Stack<Panel>(), _g2 = new Stack<Panel>();
        private Panel _p;
        private readonly string _baglantiCumlesi = @"Server=localhost\SQLEXPRESS;Database=Oto_Satis;Trusted_Connection=True;";
        private Image _arkaPlanGorseli;

        private Panel ilanEklePanel;
        private ComboBox cmbMarka, cmbVites, cmbYakit, cmbKaroseri, cmbHasar, cmbSube;
        private ComboBox cmbMensei, cmbTakas, cmbKimden, cmbRenk, cmbCekis, cmbDurum;
        private TextBox txtModel, txtKm, txtYil, txtFiyat, txtBeygir, txtMotorCc, txtPlaka;
        private Button btnKaydet, btnEkleGeri;


        private Panel ilanGuncellePanel;
        private DataGridView dgvGuncelleIlanlar;
        private ComboBox cmbGuncelleMarka, cmbGuncelleVites, cmbGuncelleYakit, cmbGuncelleKaroseri, cmbGuncelleHasar, cmbGuncelleSube;
        private ComboBox cmbGuncelleMensei, cmbGuncelleTakas, cmbGuncelleKimden, cmbGuncelleRenk, cmbGuncelleCekis, cmbGuncelleDurum;
        private TextBox txtGuncelleModel, txtGuncelleKm, txtGuncelleYil, txtGuncelleFiyat, txtGuncelleBeygir, txtGuncelleMotorCc, txtGuncelleRandevulu, txtGuncellePlaka;
        private Label lblSeciliSatisId;
        private Button btnGuncelleKaydet, btnGuncelleGeri;
        private int? _seciliSatisId = null;

        private Panel randevuPanel;
        private DataGridView dgvRandevuluAraclar, dgvRandevusuzAraclar;
        private TextBox txtRandevuAdSoyad, txtRandevuTelefon, txtRandevuNotu;
        private Label lblRandevuSeciliArac;
        private Button btnRandevuOlustur, btnRandevuGuncelle, btnRandevuSil, btnRandevuGeri;
        private int? _randevuSeciliSatisId = null;
        private string _randevuSeciliMarka = "", _randevuSeciliModel = "";
        private int _randevuSeciliYil = 0;
        private int? _silinecekRandevuId = null, _silinecekSatisId = null;
        private int? _guncellenecekRandevuId = null, _guncellenecekSatisId = null;

        private Panel hasarPanel;
        private DataGridView dgvHasarAraclar;
        private TextBox txtHasarMarka, txtHasarModel, txtHasarTramer, txtHasarAciklama;
        private ComboBox cmbHasarAgirKaydi;
        private Label lblHasarSeciliArac;
        private Button btnEksperKaydet, btnHasarSorgula, btnHasarGeri;
        private int? _hasarSeciliSatisId = null, _hasarSeciliHasarId = null;

        private Panel takasPanel;
        private Panel hareketPanel;
        private Panel raporPanel;
        private DataGridView dgvTakasTeklifleri;
        private DataGridView dgvHareketler;
        private DataGridView dgvRapor;
        private ComboBox cmbTakasIstenenArac, cmbTakasTuru, cmbTakasDurumu, cmbRaporTuru;
        private Panel tumIlanlarPanel;
        private DataGridView dgvTumIlanlar;
        private DataTable _tumIlanlarDt;
        private TextBox txtTumIlanAra, txtFiltreModel, txtFiyatMin, txtFiyatMax, txtYilMin, txtYilMax, txtKmMin, txtKmMax;
        private ComboBox cmbFiltreMarka, cmbFiltreDurum, cmbFiltreYakit, cmbFiltreVites, cmbFiltreKaroseri;
        private Label lblTumIlanSayisi;
        private TextBox txtTakasMusteriAdSoyad, txtTakasTelefon, txtTakasMusteriArac, txtTakasMusteriYil, txtTakasMusteriKM, txtTakasUsteFiyat, txtTakasAciklama;
        private Label lblTakasSeciliKayit, lblTakasDurumBilgi;
        private Button btnTakasEkle, btnTakasGuncelle, btnTakasSil, btnTakasTemizle, btnTakasGeri;
        private int? _seciliTakasId = null;

        public Form1()
        {
            InitializeComponent();
            _arkaPlanGorseli = ArkaPlanResminiGetir();

            IlanEklePaneliOlustur(); IlanGuncellePaneliOlustur();
            RandevuPaneliOlustur(); HasarPaneliOlustur(); TakasPaneliOlustur(); HareketPaneliOlustur(); RaporPaneliOlustur();

            GorselVeYerlesimAyarlariniUygula();

            this.Resize += Form1_Resize;
            this.Load += Form1_Load;
        }

        private bool SayisalAlanlarGecerliMi(int km, int yil, int beygir, int motorCc, decimal fiyat)
        {
            int maxYil = DateTime.Now.Year + 1;
            if (yil < 1950 || yil > maxYil) { MessageBox.Show($"yıl değerini doğru gir"); return false; }
            if (km < 0) { MessageBox.Show("sayısal değer gir"); return false; }
            if (fiyat <= 0) { MessageBox.Show("Fiyat değeri 0'dan büyük olmalıdır."); return false; }
            if (beygir <= 0) { MessageBox.Show("Beygir değeri 0'dan büyük olmalıdır."); return false; }
            if (motorCc <= 0) { MessageBox.Show("Motor (CC) değeri 0'dan büyük olmalıdır."); return false; }
            return true;
        }

        private Image ArkaPlanResminiGetir()
        {
            try
            {
                var resType = typeof(Form1).Assembly.GetType("Otosatis_Proje.Properties.Resources");
                if (resType != null)
                {
                    foreach (var adayAd in new[] { "arka_plan", "arkaplan", "background", "bg" })
                    {
                        var prop = resType.GetProperty(adayAd, BindingFlags.Static | BindingFlags.Public | BindingFlags.NonPublic);
                        if (prop?.GetValue(null) is Image img) return (Image)img.Clone();
                    }
                }
            }
            catch { }

            string[] dosyaAdaylari =
            {
Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "arka_plan.jpg"),
Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "arka_plan.png"),
Path.Combine(Application.StartupPath, "arka_plan.jpg"),
Path.Combine(Application.StartupPath, "arka_plan.png")
};

            foreach (var yol in dosyaAdaylari)
            {
                if (File.Exists(yol))
                {
                    using (var fs = new FileStream(yol, FileMode.Open, FileAccess.Read))
                    using (var tempImg = Image.FromStream(fs))
                    {
                        return new Bitmap(tempImg);
                    }
                }
            }

            return null;
        }

        private void GorselVeYerlesimAyarlariniUygula()
        {
            this.DoubleBuffered = true;
            this.BackColor = Color.FromArgb(18, 42, 78);

            if (_arkaPlanGorseli != null)
            {
                this.BackgroundImage = _arkaPlanGorseli;
                this.BackgroundImageLayout = ImageLayout.Stretch;
            }

            foreach (Control c in this.Controls)
            {
                if (c is Panel pnl) PanelStiliniUygula(pnl);
            }

            OkunabilirlikAyarlariniUygula(this);
        }

        private void PanelStiliniUygula(Panel pnl)
        {
            if (pnl == null) return;

            typeof(Control).GetProperty("DoubleBuffered", BindingFlags.Instance | BindingFlags.NonPublic)?.SetValue(pnl, true, null);

            pnl.BackgroundImage = null;
            pnl.BackColor = Color.FromArgb(18, 42, 78);

            OkunabilirlikAyarlariniUygula(pnl);
        }

                private void DataGridViewAyarla(DataGridView dgv, string tema = "varsayilan")
        {
            if (dgv == null) return;

            Color arka = Color.FromArgb(234, 242, 249);
            Color grid = Color.FromArgb(203, 213, 225);
            Color baslik = Color.FromArgb(30, 64, 110);
            Color satir = Color.FromArgb(248, 251, 255);
            Color altSatir = Color.FromArgb(226, 236, 247);
            Color secim = Color.FromArgb(59, 130, 246);
            Color yazi = Color.FromArgb(30, 41, 59);

            switch ((tema ?? "").ToLowerInvariant())
            {
                case "rapor":
                    arka = Color.FromArgb(236, 248, 244); grid = Color.FromArgb(183, 225, 207); baslik = Color.FromArgb(22, 101, 78);
                    satir = Color.FromArgb(248, 252, 250); altSatir = Color.FromArgb(229, 244, 237); secim = Color.FromArgb(45, 156, 120); yazi = Color.FromArgb(24, 48, 42); break;
                case "hareket":
                    arka = Color.FromArgb(238, 244, 251); grid = Color.FromArgb(196, 214, 236); baslik = Color.FromArgb(35, 72, 125);
                    satir = Color.FromArgb(249, 251, 254); altSatir = Color.FromArgb(229, 238, 248); secim = Color.FromArgb(58, 110, 170); yazi = Color.FromArgb(28, 44, 72); break;
                case "takas":
                    arka = Color.FromArgb(250, 246, 238); grid = Color.FromArgb(226, 210, 182); baslik = Color.FromArgb(112, 74, 42);
                    satir = Color.FromArgb(253, 250, 245); altSatir = Color.FromArgb(244, 236, 222); secim = Color.FromArgb(176, 122, 70); yazi = Color.FromArgb(62, 44, 28); break;
                case "hasar":
                    arka = Color.FromArgb(251, 242, 242); grid = Color.FromArgb(232, 202, 202); baslik = Color.FromArgb(132, 52, 52);
                    satir = Color.FromArgb(253, 248, 248); altSatir = Color.FromArgb(246, 234, 234); secim = Color.FromArgb(184, 92, 92); yazi = Color.FromArgb(66, 34, 34); break;
                case "randevu":
                    arka = Color.FromArgb(244, 243, 250); grid = Color.FromArgb(214, 208, 236); baslik = Color.FromArgb(78, 58, 128);
                    satir = Color.FromArgb(251, 250, 253); altSatir = Color.FromArgb(238, 235, 247); secim = Color.FromArgb(122, 96, 176); yazi = Color.FromArgb(44, 36, 72); break;
                case "satis":
                    arka = Color.FromArgb(240, 246, 250); grid = Color.FromArgb(198, 218, 232); baslik = Color.FromArgb(38, 86, 120);
                    satir = Color.FromArgb(248, 251, 253); altSatir = Color.FromArgb(231, 241, 248); secim = Color.FromArgb(62, 126, 164); yazi = Color.FromArgb(24, 46, 62); break;
            }

            dgv.BackgroundColor = arka;
            dgv.BorderStyle = BorderStyle.None;
            dgv.GridColor = grid;
            dgv.EnableHeadersVisualStyles = false;
            dgv.ColumnHeadersDefaultCellStyle.BackColor = baslik;
            dgv.ColumnHeadersDefaultCellStyle.ForeColor = Color.White;
            dgv.ColumnHeadersDefaultCellStyle.Font = new Font("Segoe UI", 9F, FontStyle.Bold);
            dgv.ColumnHeadersDefaultCellStyle.SelectionBackColor = baslik;
            dgv.ColumnHeadersDefaultCellStyle.SelectionForeColor = Color.White;
            dgv.ColumnHeadersHeight = 34;
            dgv.DefaultCellStyle.BackColor = satir;
            dgv.DefaultCellStyle.ForeColor = yazi;
            dgv.DefaultCellStyle.SelectionBackColor = secim;
            dgv.DefaultCellStyle.SelectionForeColor = Color.White;
            dgv.DefaultCellStyle.Font = new Font("Segoe UI", 9F);
            dgv.AlternatingRowsDefaultCellStyle.BackColor = altSatir;
            dgv.AlternatingRowsDefaultCellStyle.ForeColor = yazi;
            dgv.RowTemplate.Height = 30;
            dgv.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
            dgv.AutoSizeRowsMode = DataGridViewAutoSizeRowsMode.AllCells;
            dgv.RowHeadersVisible = false;
            dgv.AllowUserToResizeRows = false;
            dgv.SelectionMode = DataGridViewSelectionMode.FullRowSelect;
            dgv.MultiSelect = false;
            dgv.ReadOnly = true;
            dgv.AllowUserToAddRows = false;
            dgv.AllowUserToDeleteRows = false;
        }
        private void OkunabilirlikAyarlariniUygula(Control kok)
        {
            foreach (Control ctrl in kok.Controls)
            {
                if (ctrl is Label lbl) { lbl.BackColor = Color.Transparent; lbl.ForeColor = Color.White; }
                else if (ctrl is GroupBox gb) { gb.BackColor = Color.FromArgb(24, 52, 94); gb.ForeColor = Color.White; }
                else if (ctrl is Button btn)
                {
                    btn.BackColor = Color.FromArgb(240, 244, 248);
                    btn.ForeColor = Color.FromArgb(15, 23, 42);
                    btn.UseVisualStyleBackColor = false;
                    btn.FlatStyle = FlatStyle.Standard;
                }
                else if (ctrl is DataGridView dgv)
                {
                    DataGridViewAyarla(dgv);
                }

                if (ctrl.HasChildren) OkunabilirlikAyarlariniUygula(ctrl);
            }
        }
private void Form1_Resize(object sender, EventArgs e)
        {
            if (this.WindowState == FormWindowState.Minimized) return;

            foreach (Control c in this.Controls)
            {
                if (c is Panel pnl && pnl.Visible) PanelIceriginiOrtala(pnl);
            }
        }

        private bool SabitKoseButonuMu(Control ctrl)
        {
            if (!(ctrl is Button btn)) return false;
            string txt = (btn.Text ?? "").Trim().ToLowerInvariant();
            string name = (btn.Name ?? "").Trim().ToLowerInvariant();
            return txt == "geri" || txt == "ileri" || name.Contains("geri") || name.Contains("ileri");
        }

        private void PanelIceriginiOrtala(Panel pnl)
        {
            if (pnl == null || pnl.Controls.Count == 0) return;

            pnl.SuspendLayout();

            foreach (Control c in pnl.Controls)
            {
                if (c is Button b)
                {
                    string txt = (b.Text ?? "").Trim().ToLowerInvariant();
                    string name = (b.Name ?? "").Trim().ToLowerInvariant();
                    if (txt == "geri" || name.Contains("geri")) b.Location = new Point(12, 12);
                    else if (txt == "ileri" || name.Contains("ileri")) b.Location = new Point(95, 12);
                }
            }

            var hedefler = pnl.Controls.Cast<Control>()
            .Where(x => x.Visible && x.Width > 0 && x.Height > 0 && !SabitKoseButonuMu(x))
            .Where(x => !(x is PictureBox pb && pb.Image == null && pb.BackgroundImage == null))
            .ToList();

            if (hedefler.Count == 0) { pnl.ResumeLayout(); return; }

            int minX = hedefler.Min(x => x.Left);
            int minY = hedefler.Min(x => x.Top);
            int maxX = hedefler.Max(x => x.Right);
            int maxY = hedefler.Max(x => x.Bottom);

            int icerikGenislik = maxX - minX;
            int icerikYukseklik = maxY - minY;

            int hedefMinX = Math.Max(20, (pnl.ClientSize.Width - icerikGenislik) / 2);
            int hedefMinY = Math.Max(45, (pnl.ClientSize.Height - icerikYukseklik) / 2);

            int farkX = hedefMinX - minX;
            int farkY = hedefMinY - minY;

            if (farkX != 0 || farkY != 0)
            {
                foreach (var ctrl in hedefler) ctrl.Location = new Point(ctrl.Left + farkX, ctrl.Top + farkY);
            }

            OkunabilirlikAyarlariniUygula(pnl);
            pnl.ResumeLayout();
        }

        private void IlanKontrolOzetiGoster()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    int toplamIlan = 0;
                    using (var cmdToplam = new SqlCommand("SELECT COUNT(*) FROM dbo.Arac_Satis;", baglanti))
                        toplamIlan = Convert.ToInt32(cmdToplam.ExecuteScalar());

                    var markaSatirlari = new List<string>();
                    using (var cmdMarka = new SqlCommand(@"
SELECT
ISNULL(m.MarkaAdi, N'Belirtilmemiş') AS MarkaAdi,
COUNT(*) AS Adet
FROM dbo.Arac_Satis s
LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
GROUP BY ISNULL(m.MarkaAdi, N'Belirtilmemiş')
ORDER BY Adet DESC, MarkaAdi ASC;", baglanti))
                    using (var dr = cmdMarka.ExecuteReader())
                    {
                        while (dr.Read()) markaSatirlari.Add($"  • {dr["MarkaAdi"]}: {dr["Adet"]} ilan");
                    }

                    int takasBekleyen = 0;
                    using (var cmdTakas = new SqlCommand(@"
SELECT COUNT(*)
FROM dbo.Takas_Teklifleri
WHERE Teklif_Durumu = N'Beklemede';", baglanti))
                        takasBekleyen = Convert.ToInt32(cmdTakas.ExecuteScalar());

                    int agirHasarli = 0;
                    using (var cmdHasar = new SqlCommand(@"
SELECT COUNT(DISTINCT h.Satis_id)
FROM dbo.Arac_Hasar h
INNER JOIN dbo.Arac_Satis s ON h.Satis_id = s.Satis_id
WHERE h.Agir_Hasar_Kaydi = N'Evet';", baglanti))
                        agirHasarli = Convert.ToInt32(cmdHasar.ExecuteScalar());

                    var sb = new StringBuilder();
                    sb.AppendLine($"Toplam İlan Sayısı: {toplamIlan}");
                    sb.AppendLine();
                    sb.AppendLine("Marka Bazlı İlan Dağılımı:");
                    if (markaSatirlari.Count > 0)
                    {
                        foreach (var satir in markaSatirlari) sb.AppendLine(satir);
                    }
                    else sb.AppendLine("  • Kayıtlı ilan yok");
                    sb.AppendLine();
                    sb.AppendLine($"Takas teklifleri: {takasBekleyen}");
                    sb.AppendLine($"Ağır Kayıtlı Araç Sayısı: {agirHasarli}");

                    MessageBox.Show(sb.ToString(), "İlan özetleri", MessageBoxButtons.OK, MessageBoxIcon.Information);
                }
            }
            catch (Exception ex) { MessageBox.Show("İlan kontrolü yapılırken hata oluştu: " + ex.Message); }
        }

        private string IlanTakasDurumuGetir(int satisId)
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand(@"
SELECT TOP 1
CAST(s.Arac_Takas AS NVARCHAR(50)) AS TakasDeger
FROM dbo.Arac_Satis s
WHERE s.Satis_id = @Satis_id;", baglanti))
                {
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();

                    var raw = komut.ExecuteScalar()?.ToString()?.Trim() ?? "";
                    if (string.Equals(raw, "Evet", StringComparison.OrdinalIgnoreCase) || raw == "1" || string.Equals(raw, "True", StringComparison.OrdinalIgnoreCase)) return "Evet";
                    if (string.Equals(raw, "Hayır", StringComparison.OrdinalIgnoreCase) || string.Equals(raw, "Hayir", StringComparison.OrdinalIgnoreCase) || raw == "2" || raw == "0" || string.Equals(raw, "False", StringComparison.OrdinalIgnoreCase)) return "Hayır";

                    using (var lookupCmd = new SqlCommand(@"
SELECT TOP 1 *
FROM dbo.Arac_Takas
WHERE Takas_id = @Id;", baglanti))
                    {
                        if (int.TryParse(raw, out int takasId))
                        {
                            lookupCmd.Parameters.Add("@Id", SqlDbType.Int).Value = takasId;
                            using (var dr = lookupCmd.ExecuteReader())
                            {
                                if (dr.Read())
                                {
                                    for (int i = 0; i < dr.FieldCount; i++)
                                    {
                                        string val = dr.GetValue(i)?.ToString()?.Trim() ?? "";
                                        if (string.Equals(val, "Evet", StringComparison.OrdinalIgnoreCase)) return "Evet";
                                        if (string.Equals(val, "Hayır", StringComparison.OrdinalIgnoreCase) || string.Equals(val, "Hayir", StringComparison.OrdinalIgnoreCase)) return "Hayır";
                                    }
                                }
                            }
                        }
                    }
                }
            }
            catch { }

            return "Hayır";
        }

        private void TakasKuraliniUygula()
        {
            if (cmbTakasIstenenArac == null || cmbTakasIstenenArac.SelectedValue == null || cmbTakasIstenenArac.SelectedValue is DataRowView) return;
            if (!int.TryParse(cmbTakasIstenenArac.SelectedValue.ToString(), out int satisId)) return;

            string takasDurumu = IlanTakasDurumuGetir(satisId);

            if (string.Equals(takasDurumu, "Evet", StringComparison.OrdinalIgnoreCase))
            {
                if (lblTakasDurumBilgi != null) lblTakasDurumBilgi.Text = "İlan Takas Durumu: EVET -> Takas teklifi aktif.";
                if (btnTakasEkle != null) { btnTakasEkle.Enabled = true; btnTakasEkle.Text = "Teklif Ver"; }
            }
            else
            {
                if (lblTakasDurumBilgi != null) lblTakasDurumBilgi.Text = "İlan Takas Durumu: HAYIR -> Araca takas teklifi yapılabilir.";
                if (btnTakasEkle != null) { btnTakasEkle.Enabled = true; btnTakasEkle.Text = "Teklif Yap"; }
            }
        }

        private void TakasPaneliOlustur()
        {
            takasPanel = new Panel { Name = "takasPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            btnTakasGeri = new Button { Text = "geri", Size = new Size(75, 23), Location = new Point(12, 12) };
            btnTakasGeri.Click += btnGeri_Click;

            var lblBaslik = new Label
            {
                Text = "Takas Teklifleri (Kafa Kafaya / Üste Nakit)",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 11F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(100, 12)
            };

            dgvTakasTeklifleri = new DataGridView
            {
                Name = "dgvTakasTeklifleri",
                Location = new Point(12, 42),
                Size = new Size(1155, 220),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
            };
            DataGridViewAyarla(dgvTakasTeklifleri, "takas");
            dgvTakasTeklifleri.CellClick += dgvTakasTeklifleri_CellClick;

            lblTakasDurumBilgi = new Label
            {
                Text = "İlan Takas Durumu: Seçim bekleniyor...",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 8.5F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(14, 267)
            };

            lblTakasSeciliKayit = new Label
            {
                Text = "Seçili Takas Kaydı: Yok (Güncellemek veya silmek için üstteki listeden satır seç)",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 8.5F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(14, 284)
            };

            int solLblX = 14, solCtlX = 122, sagLblX = 408, sagCtlX = 520, startY = 304, stepY = 25;

            var lblIstenen = new Label { Text = "İstenen İlan:", ForeColor = Color.White, Location = new Point(solLblX, startY + stepY * 0 + 3), Size = new Size(104, 20) };
            cmbTakasIstenenArac = new ComboBox { Location = new Point(solCtlX, startY + stepY * 0), Size = new Size(270, 21), DropDownStyle = ComboBoxStyle.DropDownList };
            cmbTakasIstenenArac.SelectedIndexChanged += cmbTakasIstenenArac_SelectedIndexChanged;
            takasPanel.Controls.AddRange(new Control[] { lblIstenen, cmbTakasIstenenArac });

            txtTakasMusteriAdSoyad = MetinEkle(takasPanel, "Müşteri Ad Soyad:", solLblX, solCtlX, startY + stepY * 1, "", 104, 270, 21);
            txtTakasTelefon = MetinEkle(takasPanel, "Telefon:", solLblX, solCtlX, startY + stepY * 2, "", 104, 270, 21);
            txtTakasMusteriArac = MetinEkle(takasPanel, "Müşteri Aracı:", solLblX, solCtlX, startY + stepY * 3, "", 104, 270, 21);
            txtTakasMusteriYil = MetinEkle(takasPanel, "Müşteri Yıl:", solLblX, solCtlX, startY + stepY * 4, "2016", 104, 125, 21);
            txtTakasMusteriKM = MetinEkle(takasPanel, "Müşteri KM:", 252, 315, startY + stepY * 4, "120000", 60, 77, 21);

            var lblTur = new Label { Text = "Teklif Türü:", ForeColor = Color.White, Location = new Point(sagLblX, startY + stepY * 0 + 3), Size = new Size(108, 20) };
            cmbTakasTuru = new ComboBox { Location = new Point(sagCtlX, startY + stepY * 0), Size = new Size(265, 21), DropDownStyle = ComboBoxStyle.DropDownList };
            cmbTakasTuru.Items.AddRange(new object[] { "Kafa Kafaya", "Üste Para" });
            cmbTakasTuru.SelectedIndex = 0;
            cmbTakasTuru.SelectedIndexChanged += cmbTakasTuru_SelectedIndexChanged;
            takasPanel.Controls.AddRange(new Control[] { lblTur, cmbTakasTuru });

            txtTakasUsteFiyat = MetinEkle(takasPanel, "Üste Fiyat (TL):", sagLblX, sagCtlX, startY + stepY * 1, "0", 108, 265, 21);

            var lblDurum = new Label { Text = "Teklif Durumu:", ForeColor = Color.White, Location = new Point(sagLblX, startY + stepY * 2 + 3), Size = new Size(108, 20) };
            cmbTakasDurumu = new ComboBox { Location = new Point(sagCtlX, startY + stepY * 2), Size = new Size(265, 21), DropDownStyle = ComboBoxStyle.DropDownList };
            cmbTakasDurumu.Items.AddRange(new object[] { "Beklemede", "Onaylandı", "Reddedildi" });
            cmbTakasDurumu.SelectedIndex = 0;
            takasPanel.Controls.AddRange(new Control[] { lblDurum, cmbTakasDurumu });

            txtTakasAciklama = MetinEkle(takasPanel, "Açıklama:", sagLblX, sagCtlX, startY + stepY * 3, "", 108, 265, 21);

            btnTakasEkle = new Button { Text = "Teklif Yap", Location = new Point(sagCtlX, startY + stepY * 4 - 2), Size = new Size(72, 24) };
            btnTakasEkle.Click += btnTakasEkle_Click;

            btnTakasGuncelle = new Button { Text = "Güncelle", Location = new Point(sagCtlX + 76, startY + stepY * 4 - 2), Size = new Size(62, 24) };
            btnTakasGuncelle.Click += btnTakasGuncelle_Click;

            btnTakasSil = new Button { Text = "Sil", Location = new Point(sagCtlX + 142, startY + stepY * 4 - 2), Size = new Size(54, 24) };
            btnTakasSil.Click += btnTakasSil_Click;

            btnTakasTemizle = new Button { Text = "Temizle", Location = new Point(sagCtlX + 200, startY + stepY * 4 - 2), Size = new Size(65, 24) };
            btnTakasTemizle.Click += btnTakasTemizle_Click;

            takasPanel.Controls.AddRange(new Control[] {
btnTakasGeri, lblBaslik, dgvTakasTeklifleri, lblTakasDurumBilgi, lblTakasSeciliKayit,
btnTakasEkle, btnTakasGuncelle, btnTakasSil, btnTakasTemizle
});

            this.Controls.Add(takasPanel);
            TakasTuruDurumuAyarla();
        }

        private void cmbTakasIstenenArac_SelectedIndexChanged(object sender, EventArgs e) { TakasKuraliniUygula(); }

        private void TakasTuruDurumuAyarla()
        {
            if (cmbTakasTuru == null || txtTakasUsteFiyat == null) return;
            bool ustePara = string.Equals(cmbTakasTuru.Text, "Üste Para", StringComparison.OrdinalIgnoreCase);
            txtTakasUsteFiyat.Enabled = ustePara;
            if (!ustePara) txtTakasUsteFiyat.Text = "0";
        }

        private void cmbTakasTuru_SelectedIndexChanged(object sender, EventArgs e) { TakasTuruDurumuAyarla(); }

        private void TakasIlanlariniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    string sql = @"
SELECT
a.Satis_id,
ISNULL(m.MarkaAdi, N'') + N' ' + a.Arac_Model + N' (' + CAST(CAST(a.Arac_Fiyat AS BIGINT) AS NVARCHAR(20)) + N' TL)' AS IlanBaslik
FROM dbo.Arac_Satis a
LEFT JOIN dbo.Arac_Marka m ON a.Arac_Marka = m.Marka_id
ORDER BY a.Satis_id DESC;";

                    var da = new SqlDataAdapter(sql, baglanti);
                    var dt = new DataTable();
                    da.Fill(dt);

                    cmbTakasIstenenArac.SelectedIndexChanged -= cmbTakasIstenenArac_SelectedIndexChanged;
                    cmbTakasIstenenArac.DisplayMember = "IlanBaslik";
                    cmbTakasIstenenArac.ValueMember = "Satis_id";
                    cmbTakasIstenenArac.DataSource = dt;
                    cmbTakasIstenenArac.SelectedIndexChanged += cmbTakasIstenenArac_SelectedIndexChanged;

                    TakasKuraliniUygula();
                }
            }
            catch (Exception ex) { MessageBox.Show("Takas ilan listesi yüklenemedi: " + ex.Message); }
        }

        private void TakasListesiniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Takas_Select", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvTakasTeklifleri.DataSource = dt;
                }
            }
            catch (Exception ex) { MessageBox.Show("Takas teklifleri listelenemedi: " + ex.Message); }
        }

        private void dgvTakasTeklifleri_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var r = dgvTakasTeklifleri.Rows[e.RowIndex];

            if (r.Cells["Takas_ID"].Value == null || r.Cells["Takas_ID"].Value == DBNull.Value) return;

            _seciliTakasId = Convert.ToInt32(r.Cells["Takas_ID"].Value);

            if (r.Cells["Takas_Istenen_Arac_ID"].Value != null && r.Cells["Takas_Istenen_Arac_ID"].Value != DBNull.Value)
                cmbTakasIstenenArac.SelectedValue = Convert.ToInt32(r.Cells["Takas_Istenen_Arac_ID"].Value);

            txtTakasMusteriAdSoyad.Text = r.Cells["Musteri_Ad_Soyad"].Value?.ToString() ?? "";
            txtTakasTelefon.Text = r.Cells["Musteri_Telefon"].Value?.ToString() ?? "";
            txtTakasMusteriArac.Text = r.Cells["Musteri_Arac_Bilgisi"].Value?.ToString() ?? "";
            txtTakasMusteriYil.Text = r.Cells["Musteri_Arac_Yil"].Value?.ToString() ?? "2016";
            txtTakasMusteriKM.Text = r.Cells["Musteri_Arac_KM"].Value?.ToString() ?? "0";

            string tur = r.Cells["Teklif_Turu"].Value?.ToString() ?? "Kafa Kafaya";
            cmbTakasTuru.SelectedItem = tur;
            TakasTuruDurumuAyarla();

            txtTakasUsteFiyat.Text = r.Cells["Uste_Verilen_Fiyat"].Value?.ToString() ?? "0";
            cmbTakasDurumu.SelectedItem = r.Cells["Teklif_Durumu"].Value?.ToString() ?? "Beklemede";
            txtTakasAciklama.Text = r.Cells["Aciklama"].Value?.ToString() ?? "";

            lblTakasSeciliKayit.Text = $"Seçili Takas Kaydı: #{_seciliTakasId.Value} - {txtTakasMusteriAdSoyad.Text} ({tur})";
        }

        private void btnTakasEkle_Click(object sender, EventArgs e)
        {
            if (cmbTakasIstenenArac.SelectedValue == null ||
            string.IsNullOrWhiteSpace(txtTakasMusteriAdSoyad.Text) ||
            string.IsNullOrWhiteSpace(txtTakasTelefon.Text) ||
            string.IsNullOrWhiteSpace(txtTakasMusteriArac.Text))
            { MessageBox.Show("İstenen bilgileri doldurun."); return; }

            if (!int.TryParse(txtTakasMusteriYil.Text.Trim(), out int yil) ||
            !int.TryParse(txtTakasMusteriKM.Text.Trim(), out int km) ||
            !decimal.TryParse(txtTakasUsteFiyat.Text.Trim(), out decimal usteFiyat))
            { MessageBox.Show("Alanlara geçerli sayı gir."); return; }

            int istenenSatisId = Convert.ToInt32(cmbTakasIstenenArac.SelectedValue);
            string ilanTakasDurumu = IlanTakasDurumuGetir(istenenSatisId);
            string tur = cmbTakasTuru.SelectedItem?.ToString() ?? "Kafa Kafaya";
            string durum = cmbTakasDurumu.SelectedItem?.ToString() ?? "Beklemede";

            if (string.Equals(tur, "Üste Para", StringComparison.OrdinalIgnoreCase) && usteFiyat <= 0)
            { MessageBox.Show("Girilen değer 0'dan büyük olmalıdır."); return; }

            if (string.Equals(durum, "Reddedildi", StringComparison.OrdinalIgnoreCase))
            { MessageBox.Show("Takas teklifi reddedildi ve silindi."); TakasFormuTemizle(); return; }

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    using (var komut = new SqlCommand("dbo.sp_Takas_Insert", baglanti))
                    {
                        komut.CommandType = CommandType.StoredProcedure;
                        komut.Parameters.Add("@Takas_Istenen_Arac_ID", SqlDbType.Int).Value = istenenSatisId;
                        komut.Parameters.Add("@Musteri_id", SqlDbType.Int).Value = DBNull.Value;
                        komut.Parameters.Add("@Musteri_Ad_Soyad", SqlDbType.NVarChar, 120).Value = txtTakasMusteriAdSoyad.Text.Trim();
                        komut.Parameters.Add("@Musteri_Telefon", SqlDbType.NVarChar, 20).Value = txtTakasTelefon.Text.Trim();
                        komut.Parameters.Add("@Musteri_Arac_Bilgisi", SqlDbType.NVarChar, 150).Value = txtTakasMusteriArac.Text.Trim();
                        komut.Parameters.Add("@Musteri_Arac_Yil", SqlDbType.Int).Value = yil;
                        komut.Parameters.Add("@Musteri_Arac_KM", SqlDbType.Int).Value = km;
                        komut.Parameters.Add("@Teklif_Turu", SqlDbType.NVarChar, 20).Value = tur;

                        var pFiyat = komut.Parameters.Add("@Uste_Verilen_Fiyat", SqlDbType.Decimal);
                        pFiyat.Precision = 12; pFiyat.Scale = 0;
                        pFiyat.Value = string.Equals(tur, "Kafa Kafaya", StringComparison.OrdinalIgnoreCase) ? 0m : usteFiyat;

                        komut.Parameters.Add("@Teklif_Durumu", SqlDbType.NVarChar, 30).Value = durum;
                        komut.Parameters.Add("@Aciklama", SqlDbType.NVarChar, 250).Value =
                        string.IsNullOrWhiteSpace(txtTakasAciklama.Text) ? (object)DBNull.Value : txtTakasAciklama.Text.Trim();

                        komut.ExecuteNonQuery();
                    }

                    if (string.Equals(durum, "Onaylandı", StringComparison.OrdinalIgnoreCase))
                    {
                        int sonTakasId;
                        using (var idCmd = new SqlCommand("SELECT TOP 1 Takas_ID FROM dbo.Takas_Teklifleri ORDER BY Takas_ID DESC", baglanti))
                            sonTakasId = Convert.ToInt32(idCmd.ExecuteScalar());

                        using (var onayCmd = new SqlCommand("dbo.sp_Takas_OnaylaVeAktar", baglanti))
                        {
                            onayCmd.CommandType = CommandType.StoredProcedure;
                            onayCmd.Parameters.Add("@Takas_ID", SqlDbType.Int).Value = sonTakasId;
                            onayCmd.ExecuteNonQuery();
                        }

                        MessageBox.Show("Takas onaylandı. Müşteri aracı sisteme eklendi");
                    }
                    else
                    {
                        if (string.Equals(ilanTakasDurumu, "Evet", StringComparison.OrdinalIgnoreCase))
                            MessageBox.Show("İlanda takas açık olduğu için takas teklifi kaydedildi.");
                        else
                            MessageBox.Show("araca takas teklifi başarıyla eklendi.");
                    }
                }

                TakasIlanlariniYukle();
                TakasListesiniYukle();
                TakasFormuTemizle();
            }
            catch (Exception ex) { MessageBox.Show("Takas teklifi eklenirken hata oluştu: " + ex.Message); }
        }

        private void btnTakasGuncelle_Click(object sender, EventArgs e)
        {
            if (!_seciliTakasId.HasValue) { MessageBox.Show("Önce listeden güncellenecek bir takas teklifi seç."); return; }
            if (!decimal.TryParse(txtTakasUsteFiyat.Text.Trim(), out decimal usteFiyat)) { MessageBox.Show("Geçerli bir fiyat değeri gir."); return; }

            string tur = cmbTakasTuru.SelectedItem?.ToString() ?? "Kafa Kafaya";
            string durum = cmbTakasDurumu.SelectedItem?.ToString() ?? "Beklemede";

            if (string.Equals(tur, "Üste Para", StringComparison.OrdinalIgnoreCase) && usteFiyat <= 0)
            { MessageBox.Show("Değer 0'dan büyük olmalıdır."); return; }

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Takas_Update", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Takas_ID", SqlDbType.Int).Value = _seciliTakasId.Value;
                    komut.Parameters.Add("@Teklif_Turu", SqlDbType.NVarChar, 20).Value = tur;

                    var pFiyat = komut.Parameters.Add("@Uste_Verilen_Fiyat", SqlDbType.Decimal);
                    pFiyat.Precision = 12; pFiyat.Scale = 0;
                    pFiyat.Value = string.Equals(tur, "Kafa Kafaya", StringComparison.OrdinalIgnoreCase) ? 0m : usteFiyat;

                    komut.Parameters.Add("@Teklif_Durumu", SqlDbType.NVarChar, 30).Value = durum;
                    komut.Parameters.Add("@Aciklama", SqlDbType.NVarChar, 250).Value =
                    string.IsNullOrWhiteSpace(txtTakasAciklama.Text) ? (object)DBNull.Value : txtTakasAciklama.Text.Trim();

                    baglanti.Open();
                    komut.ExecuteNonQuery();
                }

                if (string.Equals(durum, "Onaylandı", StringComparison.OrdinalIgnoreCase)) MessageBox.Show("Takas onaylandı! Müşterinin aracı ilanlara eklendi.");
                else if (string.Equals(durum, "Reddedildi", StringComparison.OrdinalIgnoreCase)) MessageBox.Show("Takas teklifi reddedildi.");
                else MessageBox.Show("Takas teklifi 'Beklemede' olarak güncellendi.");

                TakasIlanlariniYukle();
                TakasListesiniYukle();
                TakasFormuTemizle();
            }
            catch (Exception ex) { MessageBox.Show("Takas teklifi güncellenirken hata oluştu: " + ex.Message); }
        }

        private void btnTakasSil_Click(object sender, EventArgs e)
        {
            if (!_seciliTakasId.HasValue) { MessageBox.Show("Önce listeden silinecek bir takas teklifi seç."); return; }

            var onay = MessageBox.Show(
            $"#{_seciliTakasId.Value} numaralı takas teklifini silmek istediğine emin misin?",
            "Takas Teklifi Silme Onayı",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Warning);

            if (onay != DialogResult.Yes) return;

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Takas_Delete", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Takas_ID", SqlDbType.Int).Value = _seciliTakasId.Value;

                    baglanti.Open();
                    komut.ExecuteNonQuery();
                }

                MessageBox.Show("Takas teklifi silindi.");
                TakasListesiniYukle();
                TakasFormuTemizle();
            }
            catch (Exception ex) { MessageBox.Show("Takas teklifi silinirken hata oluştu: " + ex.Message); }
        }

        private void btnTakasTemizle_Click(object sender, EventArgs e) { TakasFormuTemizle(); }

        private void TakasFormuTemizle()
        {
            _seciliTakasId = null;
            txtTakasMusteriAdSoyad.Clear(); txtTakasTelefon.Clear(); txtTakasMusteriArac.Clear();
            txtTakasMusteriYil.Text = "2016"; txtTakasMusteriKM.Text = "120000";
            cmbTakasTuru.SelectedIndex = 0; TakasTuruDurumuAyarla();
            txtTakasUsteFiyat.Text = "0";
            cmbTakasDurumu.SelectedIndex = 0;
            txtTakasAciklama.Clear();
            lblTakasSeciliKayit.Text = "Seçili Takas Kaydı: Yok (Güncellemek veya silmek için üstteki listeden satır seç)";
            TakasKuraliniUygula();
        }

        private int SifirKmHasarKaydiYaz(SqlConnection baglanti, int satisId, string marka, string model)
        {
            int? mevcutId = null;
            using (var checkCmd = new SqlCommand(
            "SELECT TOP 1 Hasar_id FROM dbo.Arac_Hasar WHERE Satis_id = @Satis_id ORDER BY Hasar_id DESC", baglanti))
            {
                checkCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                var res = checkCmd.ExecuteScalar();
                if (res != null && res != DBNull.Value) mevcutId = Convert.ToInt32(res);
            }

            int hId;
            if (mevcutId.HasValue)
            {
                using (var updCmd = new SqlCommand(@"
UPDATE dbo.Arac_Hasar
SET Arac_Marka = @Arac_Marka,
Arac_Model = @Arac_Model,
Agir_Hasar_Kaydi = N'Hayır',
Hasar_Aciklamasi = N'Hatasız',
Tramer_Tutari = 0
WHERE Hasar_id = @Hasar_id;", baglanti))
                {
                    updCmd.Parameters.Add("@Hasar_id", SqlDbType.Int).Value = mevcutId.Value;
                    updCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka ?? "";
                    updCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model ?? "";
                    updCmd.ExecuteNonQuery();
                }
                hId = mevcutId.Value;
            }
            else
            {
                using (var insCmd = new SqlCommand(@"
INSERT INTO dbo.Arac_Hasar
(Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari)
VALUES
(@Satis_id, @Arac_Marka, @Arac_Model, N'Hayır', N'Hatasız', 0);
SELECT CAST(SCOPE_IDENTITY() AS INT);", baglanti))
                {
                    insCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    insCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka ?? "";
                    insCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model ?? "";
                    hId = Convert.ToInt32(insCmd.ExecuteScalar());
                }
            }

            using (var updSatis = new SqlCommand(
            "UPDATE dbo.Arac_Satis SET Hasar_Kaydi = @Hasar_Kaydi WHERE Satis_id = @Satis_id", baglanti))
            {
                updSatis.Parameters.Add("@Hasar_Kaydi", SqlDbType.Int).Value = hId;
                updSatis.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                updSatis.ExecuteNonQuery();
            }

            return hId;
        }

        private void SifirKmAraclariEsitle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    var sifirKmListesi = new List<(int SatisId, string Marka, string Model)>();
                    using (var selCmd = new SqlCommand(@"
SELECT s.Satis_id, ISNULL(m.MarkaAdi, N'') AS MarkaAdi, ISNULL(s.Arac_Model, N'') AS Arac_Model
FROM dbo.Arac_Satis s
LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
WHERE s.Arac_Kilometre = 0;", baglanti))
                    using (var dr = selCmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            sifirKmListesi.Add((
                            Convert.ToInt32(dr["Satis_id"]),
                            dr["MarkaAdi"].ToString(),
                            dr["Arac_Model"].ToString()
                            ));
                        }
                    }

                    foreach (var x in sifirKmListesi) SifirKmHasarKaydiYaz(baglanti, x.SatisId, x.Marka, x.Model);
                }
            }
            catch (Exception ex) { MessageBox.Show("0 km araç hasar eşitleme sırasında hata oluştu: " + ex.Message); }
        }

        private void HasarPaneliOlustur()
        {
            hasarPanel = new Panel { Name = "hasarPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            btnHasarGeri = new Button { Text = "geri", Size = new Size(75, 23), Location = new Point(12, 12) };
            btnHasarGeri.Click += btnGeri_Click;

            var lblBaslik = new Label
            {
                Text = "Hasar ve Tramer Yönetimi",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 12F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(100, 12)
            };

            dgvHasarAraclar = new DataGridView
            {
                Name = "dgvHasarAraclar",
                Location = new Point(12, 42),
                Size = new Size(1155, 280),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
            };
            DataGridViewAyarla(dgvHasarAraclar, "hasar");
            dgvHasarAraclar.CellClick += dgvHasarAraclar_CellClick;

            lblHasarSeciliArac = new Label
            {
                Text = "Seçili Araç: Yok (Üstteki listeden bir araca tıkla)",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 9F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(15, 329)
            };

            txtHasarMarka = MetinEkle(hasarPanel, "Marka:", 15, 115, 353, "", 90, 215, 21);
            txtHasarModel = MetinEkle(hasarPanel, "Model:", 345, 445, 353, "", 90, 215, 21);

            var lblAgir = new Label { Text = "Ağır Hasar:", ForeColor = Color.White, Location = new Point(15, 383), Size = new Size(90, 20) };

            cmbHasarAgirKaydi = new ComboBox { Location = new Point(115, 380), Size = new Size(120, 21), DropDownStyle = ComboBoxStyle.DropDownList };
            cmbHasarAgirKaydi.Items.AddRange(new object[] { "Hayır", "Evet" });
            cmbHasarAgirKaydi.SelectedIndex = 0;

            txtHasarTramer = MetinEkle(hasarPanel, "Tramer (TL):", 345, 445, 380, "0", 90, 215, 21);
            txtHasarAciklama = MetinEkle(hasarPanel, "Hasar Açıklaması:", 15, 115, 407, "", 95, 545, 22);

            btnEksperKaydet = new Button { Text = "Eksper Sonucu Ekle/Güncelle", Location = new Point(115, 440), Size = new Size(215, 28) };
            btnEksperKaydet.Click += btnEksperKaydet_Click;

            btnHasarSorgula = new Button { Text = "Hasar Sorgula", Location = new Point(345, 440), Size = new Size(215, 28) };
            btnHasarSorgula.Click += btnHasarSorgula_Click;

            hasarPanel.Controls.AddRange(new Control[] {
btnHasarGeri, lblBaslik, dgvHasarAraclar, lblHasarSeciliArac,
lblAgir, cmbHasarAgirKaydi, btnEksperKaydet, btnHasarSorgula
});

            this.Controls.Add(hasarPanel);
        }

        private void HasarListesiniYukle()
        {
            try
            {
                SifirKmAraclariEsitle();

                string sql = @"
SELECT
s.Satis_id,
m.MarkaAdi AS Marka,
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
ORDER BY s.Satis_id DESC;";

                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand(sql, baglanti))
                {
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvHasarAraclar.DataSource = dt;
                }
            }
            catch (Exception ex) { MessageBox.Show("Hasar listesi yüklenemedi: " + ex.Message); }
        }

        private void dgvHasarAraclar_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var r = dgvHasarAraclar.Rows[e.RowIndex];

            _hasarSeciliSatisId = (r.Cells["Satis_id"].Value != null && r.Cells["Satis_id"].Value != DBNull.Value)
            ? Convert.ToInt32(r.Cells["Satis_id"].Value) : (int?)null;

            _hasarSeciliHasarId = (r.Cells["Hasar_id"].Value != null && r.Cells["Hasar_id"].Value != DBNull.Value)
            ? Convert.ToInt32(r.Cells["Hasar_id"].Value) : (int?)null;

            int km = (r.Cells["Kilometre"].Value != null && r.Cells["Kilometre"].Value != DBNull.Value)
            ? Convert.ToInt32(r.Cells["Kilometre"].Value) : -1;

            string marka = r.Cells["Marka"].Value?.ToString() ?? "";
            string model = r.Cells["Model"].Value?.ToString() ?? "";

            if (km == 0)
            {
                txtHasarMarka.Text = marka; txtHasarModel.Text = model;
                cmbHasarAgirKaydi.SelectedItem = "Hayır";
                txtHasarTramer.Text = "0"; txtHasarAciklama.Text = "Hatasız";
            }
            else
            {
                string agir = r.Cells["Agir_Hasar_Kaydi"].Value?.ToString() ?? "";
                string aciklama = r.Cells["Hasar_Aciklamasi"].Value?.ToString() ?? "";
                string tramer = r.Cells["Tramer_Tutari"].Value?.ToString() ?? "0";

                txtHasarMarka.Text = marka; txtHasarModel.Text = model;
                cmbHasarAgirKaydi.SelectedItem = string.Equals(agir, "Evet", StringComparison.OrdinalIgnoreCase) ? "Evet" : "Hayır";
                txtHasarTramer.Text = _hasarSeciliHasarId.HasValue ? tramer : "0";
                txtHasarAciklama.Text = _hasarSeciliHasarId.HasValue ? aciklama : "";
            }

            lblHasarSeciliArac.Text = _hasarSeciliSatisId.HasValue
            ? $"Seçili Araç: #{_hasarSeciliSatisId.Value} - {marka} {model} ({km} KM)"
            : "Seçili Araç: Yok";
        }

        private void btnEksperKaydet_Click(object sender, EventArgs e)
        {
            if (!_hasarSeciliSatisId.HasValue)
            { MessageBox.Show("Önce üstteki listeden eksper/hasar kaydı ekleyeceğin veya güncelleyeceğin aracı seç."); return; }

            string marka = txtHasarMarka.Text.Trim(), model = txtHasarModel.Text.Trim();

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    int aracKm = -1;
                    using (var kmCmd = new SqlCommand(
                    "SELECT TOP 1 Arac_Kilometre FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id", baglanti))
                    {
                        kmCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        var kmObj = kmCmd.ExecuteScalar();
                        if (kmObj != null && kmObj != DBNull.Value) aracKm = Convert.ToInt32(kmObj);
                    }

                    if (aracKm == 0)
                    {
                        string gMarka = string.IsNullOrWhiteSpace(marka) ? "Belirtilmedi" : marka;
                        string gModel = string.IsNullOrWhiteSpace(model) ? "Belirtilmedi" : model;
                        _hasarSeciliHasarId = SifirKmHasarKaydiYaz(baglanti, _hasarSeciliSatisId.Value, gMarka, gModel);

                        MessageBox.Show("Araç 0 KM olduğu için açıklama 'Hatasız', ağır kaydı 'Hayır' ve tramer '0' olarak kaydedildi.");
                        HasarListesiniYukle();
                        return;
                    }

                    string agirKaydi = cmbHasarAgirKaydi.SelectedItem?.ToString() ?? "Hayır";
                    string aciklama = txtHasarAciklama.Text.Trim();

                    if (string.IsNullOrWhiteSpace(marka) || string.IsNullOrWhiteSpace(model) || string.IsNullOrWhiteSpace(aciklama))
                    { MessageBox.Show("Marka, Model ve Hasar Açıklaması alanlarını doldur."); return; }

                    if (!decimal.TryParse(txtHasarTramer.Text.Trim(), out decimal tramer) || tramer < 0)
                    { MessageBox.Show("Tramer tutarına 0 veya pozitif bir sayı gir."); return; }

                    int? mevcutHasarId = null;
                    using (var checkCmd = new SqlCommand(
                    "SELECT TOP 1 Hasar_id FROM dbo.Arac_Hasar WHERE Satis_id = @Satis_id ORDER BY Hasar_id DESC", baglanti))
                    {
                        checkCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        var res = checkCmd.ExecuteScalar();
                        if (res != null && res != DBNull.Value) mevcutHasarId = Convert.ToInt32(res);
                    }

                    int kaydedilenId;
                    if (mevcutHasarId.HasValue)
                    {
                        string updSql = @"
UPDATE dbo.Arac_Hasar
SET Arac_Marka = @Arac_Marka,
Arac_Model = @Arac_Model,
Agir_Hasar_Kaydi = @Agir_Hasar_Kaydi,
Hasar_Aciklamasi = @Hasar_Aciklamasi,
Tramer_Tutari = @Tramer_Tutari
WHERE Hasar_id = @Hasar_id;";

                        using (var updCmd = new SqlCommand(updSql, baglanti))
                        {
                            updCmd.Parameters.Add("@Hasar_id", SqlDbType.Int).Value = mevcutHasarId.Value;
                            updCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka;
                            updCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model;
                            updCmd.Parameters.Add("@Agir_Hasar_Kaydi", SqlDbType.NVarChar, 5).Value = agirKaydi;
                            updCmd.Parameters.Add("@Hasar_Aciklamasi", SqlDbType.NVarChar, 500).Value = aciklama;

                            var pTramer = updCmd.Parameters.Add("@Tramer_Tutari", SqlDbType.Decimal);
                            pTramer.Precision = 12; pTramer.Scale = 0; pTramer.Value = tramer;

                            updCmd.ExecuteNonQuery();
                        }
                        kaydedilenId = mevcutHasarId.Value;
                    }
                    else
                    {
                        string insSql = @"
INSERT INTO dbo.Arac_Hasar
(Satis_id, Arac_Marka, Arac_Model, Agir_Hasar_Kaydi, Hasar_Aciklamasi, Tramer_Tutari)
VALUES
(@Satis_id, @Arac_Marka, @Arac_Model, @Agir_Hasar_Kaydi, @Hasar_Aciklamasi, @Tramer_Tutari);
SELECT CAST(SCOPE_IDENTITY() AS INT);";

                        using (var insCmd = new SqlCommand(insSql, baglanti))
                        {
                            insCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                            insCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka;
                            insCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model;
                            insCmd.Parameters.Add("@Agir_Hasar_Kaydi", SqlDbType.NVarChar, 5).Value = agirKaydi;
                            insCmd.Parameters.Add("@Hasar_Aciklamasi", SqlDbType.NVarChar, 500).Value = aciklama;

                            var pTramer = insCmd.Parameters.Add("@Tramer_Tutari", SqlDbType.Decimal);
                            pTramer.Precision = 12; pTramer.Scale = 0; pTramer.Value = tramer;

                            kaydedilenId = Convert.ToInt32(insCmd.ExecuteScalar());
                        }
                    }

                    using (var updSatis = new SqlCommand(
                    "UPDATE dbo.Arac_Satis SET Hasar_Kaydi = @Hasar_Kaydi WHERE Satis_id = @Satis_id", baglanti))
                    {
                        updSatis.Parameters.Add("@Hasar_Kaydi", SqlDbType.Int).Value = kaydedilenId;
                        updSatis.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        updSatis.ExecuteNonQuery();
                    }

                    _hasarSeciliHasarId = kaydedilenId;
                }

                MessageBox.Show("Eksper sonucu kaydedildi/güncellendi.");
                HasarListesiniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Eksper sonucu kaydedilirken hata oluştu: " + ex.Message); }
        }

        private void btnHasarSorgula_Click(object sender, EventArgs e)
        {
            if (!_hasarSeciliSatisId.HasValue)
            { MessageBox.Show("Önce üstteki listeden hasar durumunu sorgulayacağın aracı seç."); return; }

            try
            {
                SifirKmAraclariEsitle();

                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    string sql = @"
SELECT TOP 1
s.Satis_id,
s.Arac_Kilometre,
ISNULL(h.Arac_Marka, m.MarkaAdi) AS Marka,
ISNULL(h.Arac_Model, s.Arac_Model) AS Model,
h.Hasar_id,
h.Agir_Hasar_Kaydi,
h.Tramer_Tutari,
h.Hasar_Aciklamasi
FROM dbo.Arac_Satis s
LEFT JOIN dbo.Arac_Marka m ON s.Arac_Marka = m.Marka_id
LEFT JOIN dbo.Arac_Hasar h ON h.Satis_id = s.Satis_id
WHERE s.Satis_id = @Satis_id
ORDER BY h.Hasar_id DESC;";

                    using (var komut = new SqlCommand(sql, baglanti))
                    {
                        komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        using (var dr = komut.ExecuteReader())
                        {
                            if (!dr.Read()) { MessageBox.Show("Seçilen araç kaydı bulunamadı."); return; }

                            string marka = dr["Marka"]?.ToString() ?? "";
                            string model = dr["Model"]?.ToString() ?? "";

                            if (dr["Hasar_id"] == DBNull.Value)
                            {
                                MessageBox.Show(
                                $"Araç: {marka} {model} (Satış ID: #{_hasarSeciliSatisId.Value})\n\nBu araç için henüz eksper / hasar kaydı girilmemiş.",
                                "Hasar Durumu Sorgulama",
                                MessageBoxButtons.OK,
                                MessageBoxIcon.Information);
                                return;
                            }

                            string agir = dr["Agir_Hasar_Kaydi"]?.ToString() ?? "Hayır";
                            decimal tramer = dr["Tramer_Tutari"] != DBNull.Value ? Convert.ToDecimal(dr["Tramer_Tutari"]) : 0m;
                            string aciklama = dr["Hasar_Aciklamasi"]?.ToString() ?? "Açıklama yok";

                            string msg =
                            $"Araç: {marka} {model} (Satış ID: #{_hasarSeciliSatisId.Value})\n" +
                            $"Ağır Hasar Kaydı: {agir}\n" +
                            $"Tramer Tutarı: {tramer:N0} TL\n" +
                            $"Boya / Değişen / Eksper Açıklaması: {aciklama}";

                            MessageBox.Show(msg, "Hasar Durumu Sorgulama", MessageBoxButtons.OK, MessageBoxIcon.Information);
                        }
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("Hasar sorgulanırken hata oluştu: " + ex.Message); }
        }

        private void IlanEklePaneliOlustur()
        {
            ilanEklePanel = new Panel { Name = "ilanEklePanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            btnEkleGeri = new Button { Text = "geri", Size = new Size(75, 23), Location = new Point(12, 12) };
            btnEkleGeri.Click += btnGeri_Click;

            var lblBaslik = new Label
            {
                Text = "Yeni İlan Ekle",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 14F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(315, 10)
            };

            ilanEklePanel.Controls.Add(btnEkleGeri);
            ilanEklePanel.Controls.Add(lblBaslik);

            int solLblX = 25, solCtlX = 145, sagLblX = 415, sagCtlX = 545, startY = 46, stepY = 33;

            cmbMarka = SecimEkle(ilanEklePanel, "Marka:", solLblX, solCtlX, startY + stepY * 0);
            txtModel = MetinEkle(ilanEklePanel, "Model:", solLblX, solCtlX, startY + stepY * 1, "");
            cmbVites = SecimEkle(ilanEklePanel, "Vites:", solLblX, solCtlX, startY + stepY * 2);
            cmbYakit = SecimEkle(ilanEklePanel, "Yakıt:", solLblX, solCtlX, startY + stepY * 3);
            cmbKaroseri = SecimEkle(ilanEklePanel, "Karoseri:", solLblX, solCtlX, startY + stepY * 4);
            cmbHasar = SecimEkle(ilanEklePanel, "Hasar Kaydı:", solLblX, solCtlX, startY + stepY * 5);
            cmbSube = SecimEkle(ilanEklePanel, "Şube / Konum:", solLblX, solCtlX, startY + stepY * 6);
            cmbMensei = SecimEkle(ilanEklePanel, "Menşei:", solLblX, solCtlX, startY + stepY * 7);
            txtKm = MetinEkle(ilanEklePanel, "Kilometre:", solLblX, solCtlX, startY + stepY * 8, "0");

            txtYil = MetinEkle(ilanEklePanel, "Yıl:", sagLblX, sagCtlX, startY + stepY * 0, "2020");
            cmbTakas = SecimEkle(ilanEklePanel, "Takas:", sagLblX, sagCtlX, startY + stepY * 1);
            cmbKimden = SecimEkle(ilanEklePanel, "Kimden:", sagLblX, sagCtlX, startY + stepY * 2);
            cmbRenk = SecimEkle(ilanEklePanel, "Renk:", sagLblX, sagCtlX, startY + stepY * 3);
            cmbCekis = SecimEkle(ilanEklePanel, "Çekiş:", sagLblX, sagCtlX, startY + stepY * 4);
            cmbDurum = SecimEkle(ilanEklePanel, "Durum:", sagLblX, sagCtlX, startY + stepY * 5);
            txtFiyat = MetinEkle(ilanEklePanel, "Fiyat:", sagLblX, sagCtlX, startY + stepY * 6, "0");
            txtBeygir = MetinEkle(ilanEklePanel, "Beygir:", sagLblX, sagCtlX, startY + stepY * 7, "100");
            txtMotorCc = MetinEkle(ilanEklePanel, "Motor (CC):", sagLblX, sagCtlX, startY + stepY * 8, "1600");
            txtPlaka = MetinEkle(ilanEklePanel, "Plaka:", sagLblX, sagCtlX, startY + stepY * 9, "");

            btnKaydet = new Button { Text = "İlanı Kaydet", Location = new Point(sagCtlX, startY + stepY * 10), Size = new Size(190, 28) };
            btnKaydet.Click += btnKaydet_Click;
            ilanEklePanel.Controls.Add(btnKaydet);

            this.Controls.Add(ilanEklePanel);
        }

        private void IlanGuncellePaneliOlustur()
        {
            ilanGuncellePanel = new Panel { Name = "ilanGuncellePanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            btnGuncelleGeri = new Button { Text = "geri", Size = new Size(75, 23), Location = new Point(12, 12) };
            btnGuncelleGeri.Click += btnGeri_Click;

            var lblBaslik = new Label
            {
                Text = "Mevcut İlanı Güncelle",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 12F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(100, 12)
            };

            lblSeciliSatisId = new Label { Text = "Seçili İlan: Yok (Listeden bir ilana tıkla)", ForeColor = Color.White, AutoSize = true, Location = new Point(310, 15) };

            dgvGuncelleIlanlar = new DataGridView
            {
                Location = new Point(12, 42),
                Size = new Size(1155, 200),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
            };
            DataGridViewAyarla(dgvGuncelleIlanlar, "satis");
            dgvGuncelleIlanlar.CellClick += dgvGuncelleIlanlar_CellClick;

            int solLblX = 15, solCtlX = 115, sagLblX = 405, sagCtlX = 505, startY = 250, stepY = 25;

            cmbGuncelleMarka = SecimEkle(ilanGuncellePanel, "Marka:", solLblX, solCtlX, startY + stepY * 0, 95, 165, 21);
            txtGuncelleModel = MetinEkle(ilanGuncellePanel, "Model:", solLblX, solCtlX, startY + stepY * 1, "", 95, 165, 21);
            cmbGuncelleVites = SecimEkle(ilanGuncellePanel, "Vites:", solLblX, solCtlX, startY + stepY * 2, 95, 165, 21);
            cmbGuncelleYakit = SecimEkle(ilanGuncellePanel, "Yakıt:", solLblX, solCtlX, startY + stepY * 3, 95, 165, 21);
            cmbGuncelleKaroseri = SecimEkle(ilanGuncellePanel, "Karoseri:", solLblX, solCtlX, startY + stepY * 4, 95, 165, 21);
            cmbGuncelleHasar = SecimEkle(ilanGuncellePanel, "Hasar:", solLblX, solCtlX, startY + stepY * 5, 95, 165, 21);
            cmbGuncelleSube = SecimEkle(ilanGuncellePanel, "Şube:", solLblX, solCtlX, startY + stepY * 6, 95, 165, 21);
            cmbGuncelleMensei = SecimEkle(ilanGuncellePanel, "Menşei:", solLblX, solCtlX, startY + stepY * 7, 95, 165, 21);
            txtGuncelleKm = MetinEkle(ilanGuncellePanel, "KM:", solLblX, solCtlX, startY + stepY * 8, "0", 95, 165, 21);
            txtGuncelleRandevulu = MetinEkle(ilanGuncellePanel, "Randevu:", solLblX, solCtlX, startY + stepY * 9, "Randevu Yok", 95, 165, 21);
            txtGuncellePlaka = MetinEkle(ilanGuncellePanel, "Plaka:", solLblX, solCtlX, startY + stepY * 10, "", 95, 165, 21);

            txtGuncelleYil = MetinEkle(ilanGuncellePanel, "Yıl:", sagLblX, sagCtlX, startY + stepY * 0, "2020", 95, 165, 21);
            cmbGuncelleTakas = SecimEkle(ilanGuncellePanel, "Takas:", sagLblX, sagCtlX, startY + stepY * 1, 95, 165, 21);
            cmbGuncelleKimden = SecimEkle(ilanGuncellePanel, "Kimden:", sagLblX, sagCtlX, startY + stepY * 2, 95, 165, 21);
            cmbGuncelleRenk = SecimEkle(ilanGuncellePanel, "Renk:", sagLblX, sagCtlX, startY + stepY * 3, 95, 165, 21);
            cmbGuncelleCekis = SecimEkle(ilanGuncellePanel, "Çekiş:", sagLblX, sagCtlX, startY + stepY * 4, 95, 165, 21);
            cmbGuncelleDurum = SecimEkle(ilanGuncellePanel, "Durum:", sagLblX, sagCtlX, startY + stepY * 5, 95, 165, 21);
            txtGuncelleFiyat = MetinEkle(ilanGuncellePanel, "Fiyat:", sagLblX, sagCtlX, startY + stepY * 6, "0", 95, 165, 21);
            txtGuncelleBeygir = MetinEkle(ilanGuncellePanel, "Beygir:", sagLblX, sagCtlX, startY + stepY * 7, "100", 95, 165, 21);
            txtGuncelleMotorCc = MetinEkle(ilanGuncellePanel, "Motor CC:", sagLblX, sagCtlX, startY + stepY * 8, "1600", 95, 165, 21);

            btnGuncelleKaydet = new Button
            {
                Text = "Secili Ilani Guncelle",
                Location = new Point(sagCtlX, startY + stepY * 10 - 2),
                Size = new Size(165, 24)
            };
            btnGuncelleKaydet.Click += btnGuncelleKaydet_Click;

            var btnGuncelleSil = new Button
            {
                Text = "Secili Ilani Kaldir",
                Location = new Point(sagCtlX + 175, startY + stepY * 10 - 2),
                Size = new Size(150, 24)
            };
            btnGuncelleSil.Click += btnGuncelleIlanSil_Click;

            ilanGuncellePanel.Controls.AddRange(new Control[] {
btnGuncelleGeri, lblBaslik, lblSeciliSatisId, dgvGuncelleIlanlar, btnGuncelleKaydet, btnGuncelleSil
});

            this.Controls.Add(ilanGuncellePanel);
        }

        private void RandevuPaneliOlustur()
        {
            randevuPanel = new Panel { Name = "randevuPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            btnRandevuGeri = new Button { Text = "geri", Size = new Size(75, 23), Location = new Point(12, 12) };
            btnRandevuGeri.Click += btnGeri_Click;

            var lblRandevuluBaslik = new Label
            {
                Name = "lblRandevuluAraclar",
                Text = "Randevulu Araclar",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 10F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(100, 14)
            };

            dgvRandevuluAraclar = new DataGridView
            {
                Name = "RandevuluAraclar",
                Location = new Point(12, 38),
                Size = new Size(1160, 165),
                Anchor = AnchorStyles.Top | AnchorStyles.Left | AnchorStyles.Right,
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
            };
            DataGridViewAyarla(dgvRandevuluAraclar, "randevu");
            dgvRandevuluAraclar.CellClick += dgvRandevuluAraclar_CellClick;

            var lblRandevusuzBaslik = new Label
            {
                Name = "lblRandevusuzAraclar",
                Text = "Randevusuz Araclar",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 10F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(12, 214)
            };

            dgvRandevusuzAraclar = new DataGridView
            {
                Name = "RandevusuzAraclar",
                Location = new Point(12, 236),
                Size = new Size(1160, 165),
                Anchor = AnchorStyles.Top | AnchorStyles.Left | AnchorStyles.Right,
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill
            };
            DataGridViewAyarla(dgvRandevusuzAraclar, "randevu");
            dgvRandevusuzAraclar.CellClick += dgvRandevusuzAraclar_CellClick;

            lblRandevuSeciliArac = new Label
            {
                Text = "Secili Arac: Yok",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 9F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(15, 412)
            };

            txtRandevuAdSoyad = MetinEkle(randevuPanel, "Isim Soyisim:", 15, 120, 438, "", 100, 260, 23);
            txtRandevuTelefon = MetinEkle(randevuPanel, "Iletisim No:", 400, 500, 438, "", 95, 190, 23);
            txtRandevuNotu = MetinEkle(randevuPanel, "Randevu Notu:", 15, 120, 468, "", 100, 570, 23);

            btnRandevuOlustur = new Button { Text = "Randevu Olustur", Location = new Point(15, 500), Size = new Size(165, 30) };
            btnRandevuOlustur.Click += btnRandevuOlustur_Click;

            btnRandevuGuncelle = new Button { Text = "Randevu Guncelle", Location = new Point(190, 500), Size = new Size(165, 30) };
            btnRandevuGuncelle.Click += btnRandevuGuncelle_Click;

            btnRandevuSil = new Button { Text = "Randevu Sil", Location = new Point(365, 500), Size = new Size(165, 30) };
            btnRandevuSil.Click += btnRandevuSil_Click;

            randevuPanel.Controls.AddRange(new Control[] {
btnRandevuGeri, lblRandevuluBaslik, dgvRandevuluAraclar,
lblRandevusuzBaslik, dgvRandevusuzAraclar, lblRandevuSeciliArac,
btnRandevuOlustur, btnRandevuGuncelle, btnRandevuSil
});

            this.Controls.Add(randevuPanel);
        }

        private ComboBox SecimEkle(Panel hedefPanel, string etiket, int lblX, int ctlX, int y,
        int lblGenislik = 115, int ctlGenislik = 190, int ctlYukseklik = 23)
        {
            var lbl = new Label { Text = etiket, ForeColor = Color.White, BackColor = Color.Transparent, Location = new Point(lblX, y + 3), Size = new Size(lblGenislik, 20) };
            var cmb = new ComboBox { Location = new Point(ctlX, y), Size = new Size(ctlGenislik, ctlYukseklik), DropDownStyle = ComboBoxStyle.DropDownList };
            hedefPanel.Controls.Add(lbl); hedefPanel.Controls.Add(cmb);
            return cmb;
        }

        private TextBox MetinEkle(Panel hedefPanel, string etiket, int lblX, int ctlX, int y, string varsayilan,
        int lblGenislik = 115, int ctlGenislik = 190, int ctlYukseklik = 23)
        {
            var lbl = new Label { Text = etiket, ForeColor = Color.White, BackColor = Color.Transparent, Location = new Point(lblX, y + 3), Size = new Size(lblGenislik, 20) };
            var txt = new TextBox { Text = varsayilan, Location = new Point(ctlX, y), Size = new Size(ctlGenislik, ctlYukseklik) };
            hedefPanel.Controls.Add(lbl); hedefPanel.Controls.Add(txt);
            return txt;
        }

        private void SecenekleriYukle(
ComboBox m, ComboBox v, ComboBox y, ComboBox k, ComboBox h, ComboBox s,
ComboBox mn, ComboBox tk, ComboBox km, ComboBox rn, ComboBox ck, ComboBox dr)
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();
                    ComboBoxBagla(baglanti, m, "Arac_Marka", "Marka_id");
                    ComboBoxBagla(baglanti, v, "Arac_Vites", "Vites_id");
                    ComboBoxBagla(baglanti, y, "Arac_Yakit_Tipi", "Yakit_id");
                    ComboBoxBagla(baglanti, k, "Arac_Karoseri", "Karoseri_id");
                    ComboBoxBagla(baglanti, h, "Arac_Hasar", "Hasar_id");
                    ComboBoxBagla(baglanti, s, "Subeler", "Sube_id");
                    ComboBoxBagla(baglanti, mn, "Arac_Mensei", "mensei_id");
                    ComboBoxBagla(baglanti, tk, "Arac_Takas", "Takas_id");
                    ComboBoxBagla(baglanti, km, "Arac_Kimden", "Kimden_id");
                    ComboBoxBagla(baglanti, rn, "Arac_Renk", "Renk_id");
                    ComboBoxBagla(baglanti, ck, "Arac_Cekis_Tipi", "cekis_id");
                    ComboBoxBagla(baglanti, dr, "Arac_Durum", "Durum_id");
                }
            }
            catch (Exception ex) { MessageBox.Show("Seçenekler yüklenirken hata oluştu: " + ex.Message); }
        }

        private void ComboBoxBagla(SqlConnection baglanti, ComboBox cmb, string tabloAdi, string idSutun)
        {
            using (var da = new SqlDataAdapter($"SELECT * FROM [{tabloAdi}]", baglanti))
            {
                var dt = new DataTable();
                da.Fill(dt);

                var gorunenKolon = dt.Columns
                .Cast<DataColumn>()
                .FirstOrDefault(c => !string.Equals(c.ColumnName, idSutun, StringComparison.OrdinalIgnoreCase))
                ?? dt.Columns[idSutun];

                cmb.DataSource = dt;
                cmb.ValueMember = idSutun;
                cmb.DisplayMember = gorunenKolon.ColumnName;
            }
        }

        private void RandevuListeleriniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    using (var daRandevulu = new SqlDataAdapter(@"
SELECT
    ar.Arac_Randevu_id,
    ar.Satis_id,
    ar.Musteri_id,
    ar.Randevu_id,
    ISNULL(m.MarkaAdi, ar.Arac_Marka) AS Marka,
    ar.Arac_Model AS Model,
    ar.Arac_Yil AS Yil,
    ar.Musteri_Ad_Soyad,
    ar.Iletisim_No,
    ar.Randevu_Notu,
    ar.Randevu_Tarihi
FROM dbo.Arac_Randevu ar
LEFT JOIN dbo.Arac_Marka m ON TRY_CONVERT(int, ar.Arac_Marka) = m.Marka_id
ORDER BY ar.Arac_Randevu_id DESC", baglanti))
                    {
                        var dtRandevulu = new DataTable();
                        daRandevulu.Fill(dtRandevulu);
                        dgvRandevuluAraclar.DataSource = dtRandevulu;
                        if (dgvRandevuluAraclar.Columns.Contains("Arac_Randevu_id")) dgvRandevuluAraclar.Columns["Arac_Randevu_id"].HeaderText = "Randevu ID";
                        if (dgvRandevuluAraclar.Columns.Contains("Satis_id")) dgvRandevuluAraclar.Columns["Satis_id"].HeaderText = "Ilan ID";
                        if (dgvRandevuluAraclar.Columns.Contains("Musteri_id")) dgvRandevuluAraclar.Columns["Musteri_id"].Visible = false;
                        if (dgvRandevuluAraclar.Columns.Contains("Randevu_id")) dgvRandevuluAraclar.Columns["Randevu_id"].Visible = false;
                        if (dgvRandevuluAraclar.Columns.Contains("Musteri_Ad_Soyad")) dgvRandevuluAraclar.Columns["Musteri_Ad_Soyad"].HeaderText = "Musteri";
                        if (dgvRandevuluAraclar.Columns.Contains("Iletisim_No")) dgvRandevuluAraclar.Columns["Iletisim_No"].HeaderText = "Iletisim";
                        if (dgvRandevuluAraclar.Columns.Contains("Randevu_Notu")) dgvRandevuluAraclar.Columns["Randevu_Notu"].HeaderText = "Not";
                        if (dgvRandevuluAraclar.Columns.Contains("Randevu_Tarihi")) dgvRandevuluAraclar.Columns["Randevu_Tarihi"].HeaderText = "Tarih";
                    }

                    using (var daRandevusuz = new SqlDataAdapter(@"
SELECT v.*
FROM dbo.vw_Arac_Satis_Detay v
WHERE NOT EXISTS (
SELECT 1 FROM dbo.Arac_Randevu ar WHERE ar.Satis_id = v.Satis_id
)
ORDER BY v.Satis_id DESC", baglanti))
                    {
                        var dtRandevusuz = new DataTable();
                        daRandevusuz.Fill(dtRandevusuz);
                        dgvRandevusuzAraclar.DataSource = dtRandevusuz;
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("Randevu listeleri yüklenemedi: " + ex.Message); }
        }

        private void dgvRandevuluAraclar_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var r = dgvRandevuluAraclar.Rows[e.RowIndex];

            _silinecekRandevuId = (r.Cells["Arac_Randevu_id"].Value != null && r.Cells["Arac_Randevu_id"].Value != DBNull.Value)
            ? Convert.ToInt32(r.Cells["Arac_Randevu_id"].Value) : (int?)null;

            _silinecekSatisId = (r.Cells["Satis_id"].Value != null && r.Cells["Satis_id"].Value != DBNull.Value)
            ? Convert.ToInt32(r.Cells["Satis_id"].Value) : (int?)null;

            _guncellenecekRandevuId = _silinecekRandevuId;
            _guncellenecekSatisId = _silinecekSatisId;

            string marka = (dgvRandevuluAraclar.Columns.Contains("Marka") ? r.Cells["Marka"].Value?.ToString() : r.Cells["Arac_Marka"].Value?.ToString()) ?? "";
            string model = (dgvRandevuluAraclar.Columns.Contains("Model") ? r.Cells["Model"].Value?.ToString() : r.Cells["Arac_Model"].Value?.ToString()) ?? "";
            string adSoyad = r.Cells["Musteri_Ad_Soyad"].Value?.ToString() ?? "";
            string tel = r.Cells["Iletisim_No"].Value?.ToString() ?? "";
            string notu = r.Cells["Randevu_Notu"].Value?.ToString() ?? "";

            txtRandevuAdSoyad.Text = adSoyad; txtRandevuTelefon.Text = tel; txtRandevuNotu.Text = notu;

            lblRandevuSeciliArac.Text = $"Randevulu Kayıt -> Satis_id: {_silinecekSatisId} | {marka} {model} | {adSoyad} ({tel})";
        }

        private void dgvRandevusuzAraclar_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;
            var r = dgvRandevusuzAraclar.Rows[e.RowIndex];
            if (r.Cells["Satis_id"].Value == null || r.Cells["Satis_id"].Value == DBNull.Value) return;

            _randevuSeciliSatisId = Convert.ToInt32(r.Cells["Satis_id"].Value);
            _randevuSeciliMarka = r.Cells["Marka"].Value?.ToString() ?? "";
            _randevuSeciliModel = r.Cells["Model"].Value?.ToString() ?? "";
            _randevuSeciliYil = r.Cells["Yil"].Value != null && r.Cells["Yil"].Value != DBNull.Value ? Convert.ToInt32(r.Cells["Yil"].Value) : 0;

            lblRandevuSeciliArac.Text = $"Seçili Randevusuz Araç: #{_randevuSeciliSatisId.Value} - {_randevuSeciliMarka} {_randevuSeciliModel} ({_randevuSeciliYil})";
        }

        private void btnRandevuOlustur_Click(object sender, EventArgs e)
        {
            if (!_randevuSeciliSatisId.HasValue)
            { MessageBox.Show("Önce alttaki Randevusuz Araçlar listesinden bir araç seç."); return; }

            string adSoyad = txtRandevuAdSoyad.Text.Trim(), tel = txtRandevuTelefon.Text.Trim(), girilenNot = txtRandevuNotu.Text.Trim();

            if (string.IsNullOrWhiteSpace(adSoyad) || string.IsNullOrWhiteSpace(tel))
            { MessageBox.Show("İsim Soyisim ve İletişim No alanlarını doldur."); return; }

            var parcalar = adSoyad.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            string ad = parcalar.Length > 0 ? parcalar[0] : adSoyad;
            string soyad = parcalar.Length > 1 ? string.Join(" ", parcalar.Skip(1)) : "";

            string randevuNotu = string.IsNullOrWhiteSpace(girilenNot) ? $"{adSoyad} ({tel})" : girilenNot;

            var onay = MessageBox.Show(
            $"#{_randevuSeciliSatisId.Value} ({_randevuSeciliMarka} {_randevuSeciliModel}) için {adSoyad} adına randevu oluşturulsun mu?",
            "Randevu Onayı",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Question);

            if (onay != DialogResult.Yes) return;

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    string musteriTablo = MusteriTablosunuBul(baglanti);
                    if (string.IsNullOrEmpty(musteriTablo)) { MessageBox.Show("Müşteri tablosu bulunamadı."); return; }

                    int musteriId = MusteriGetirVeyaEkle(baglanti, musteriTablo, ad, soyad, tel);
                    int? siradakiRandevuId = SiradakiRandevuIdGetir(baglanti);
                    bool randevuIdKolonuVar = KolonVarMi(baglanti, "Arac_Randevu", "Randevu_id");

                    string insertSql = randevuIdKolonuVar && siradakiRandevuId.HasValue
                    ? @"INSERT INTO dbo.Arac_Randevu
(Satis_id, Musteri_id, Randevu_id, Arac_Marka, Arac_Model, Arac_Yil, Musteri_Ad_Soyad, Iletisim_No, Randevu_Notu)
VALUES
(@Satis_id, @Musteri_id, @Randevu_id, @Arac_Marka, @Arac_Model, @Arac_Yil, @Musteri_Ad_Soyad, @Iletisim_No, @Randevu_Notu)"
                    : @"INSERT INTO dbo.Arac_Randevu
(Satis_id, Musteri_id, Arac_Marka, Arac_Model, Arac_Yil, Musteri_Ad_Soyad, Iletisim_No, Randevu_Notu)
VALUES
(@Satis_id, @Musteri_id, @Arac_Marka, @Arac_Model, @Arac_Yil, @Musteri_Ad_Soyad, @Iletisim_No, @Randevu_Notu)";

                    using (var insertCmd = new SqlCommand(insertSql, baglanti))
                    {
                        insertCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _randevuSeciliSatisId.Value;
                        insertCmd.Parameters.Add("@Musteri_id", SqlDbType.Int).Value = musteriId;
                        if (randevuIdKolonuVar && siradakiRandevuId.HasValue)
                            insertCmd.Parameters.Add("@Randevu_id", SqlDbType.Int).Value = siradakiRandevuId.Value;
                        insertCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = _randevuSeciliMarka;
                        insertCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = _randevuSeciliModel;
                        insertCmd.Parameters.Add("@Arac_Yil", SqlDbType.Int).Value = _randevuSeciliYil;
                        insertCmd.Parameters.Add("@Musteri_Ad_Soyad", SqlDbType.NVarChar, 200).Value = adSoyad;
                        insertCmd.Parameters.Add("@Iletisim_No", SqlDbType.NVarChar, 50).Value = tel;
                        insertCmd.Parameters.Add("@Randevu_Notu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                        insertCmd.ExecuteNonQuery();
                    }

                    using (var updateSatis = new SqlCommand(
                    "UPDATE dbo.Arac_Satis SET Randevulu = @Randevulu WHERE Satis_id = @Satis_id", baglanti))
                    {
                        updateSatis.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                        updateSatis.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _randevuSeciliSatisId.Value;
                        updateSatis.ExecuteNonQuery();
                    }
                }

                MessageBox.Show("Randevu oluşturuldu.");
                txtRandevuAdSoyad.Clear(); txtRandevuTelefon.Clear(); txtRandevuNotu.Clear();
                _randevuSeciliSatisId = null;
                lblRandevuSeciliArac.Text = "Seçili Araç: Yok";
                RandevuListeleriniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Randevu oluşturulurken hata oluştu: " + ex.Message); }
        }

        private void btnRandevuGuncelle_Click(object sender, EventArgs e)
        {
            if (!_guncellenecekRandevuId.HasValue && !_guncellenecekSatisId.HasValue)
            { MessageBox.Show("Önce üstteki Randevulu Araçlar listesinden güncellenecek randevuyu seç."); return; }

            string adSoyad = txtRandevuAdSoyad.Text.Trim(), tel = txtRandevuTelefon.Text.Trim(), girilenNot = txtRandevuNotu.Text.Trim();

            if (string.IsNullOrWhiteSpace(adSoyad) || string.IsNullOrWhiteSpace(tel))
            { MessageBox.Show("İsim Soyisim ve İletişim No alanlarını doldur."); return; }

            string randevuNotu = string.IsNullOrWhiteSpace(girilenNot) ? $"{adSoyad} ({tel})" : girilenNot;

            var onay = MessageBox.Show(
            "Seçili randevu bilgilerini ve notunu güncellemek istiyor musun?",
            "Randevu Güncelleme Onayı",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Question);

            if (onay != DialogResult.Yes) return;

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    int? hedefSatisId = _guncellenecekSatisId;
                    if (!hedefSatisId.HasValue && _guncellenecekRandevuId.HasValue)
                    {
                        using (var getSatisCmd = new SqlCommand(
                        "SELECT TOP 1 Satis_id FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Arac_Randevu_id", baglanti))
                        {
                            getSatisCmd.Parameters.Add("@Arac_Randevu_id", SqlDbType.Int).Value = _guncellenecekRandevuId.Value;
                            var res = getSatisCmd.ExecuteScalar();
                            if (res != null && res != DBNull.Value) hedefSatisId = Convert.ToInt32(res);
                        }
                    }

                    string updRandevuSql = _guncellenecekRandevuId.HasValue
                    ? @"UPDATE dbo.Arac_Randevu
SET Musteri_Ad_Soyad = @Musteri_Ad_Soyad,
Iletisim_No = @Iletisim_No,
Randevu_Notu = @Randevu_Notu
WHERE Arac_Randevu_id = @Id"
                    : @"UPDATE dbo.Arac_Randevu
SET Musteri_Ad_Soyad = @Musteri_Ad_Soyad,
Iletisim_No = @Iletisim_No,
Randevu_Notu = @Randevu_Notu
WHERE Satis_id = @Id";

                    using (var updRandevuCmd = new SqlCommand(updRandevuSql, baglanti))
                    {
                        updRandevuCmd.Parameters.Add("@Musteri_Ad_Soyad", SqlDbType.NVarChar, 200).Value = adSoyad;
                        updRandevuCmd.Parameters.Add("@Iletisim_No", SqlDbType.NVarChar, 50).Value = tel;
                        updRandevuCmd.Parameters.Add("@Randevu_Notu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                        updRandevuCmd.Parameters.Add("@Id", SqlDbType.Int).Value = _guncellenecekRandevuId ?? hedefSatisId.Value;
                        updRandevuCmd.ExecuteNonQuery();
                    }

                    if (hedefSatisId.HasValue)
                    {
                        using (var updSatisCmd = new SqlCommand(
                        "UPDATE dbo.Arac_Satis SET Randevulu = @Randevulu WHERE Satis_id = @Satis_id", baglanti))
                        {
                            updSatisCmd.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                            updSatisCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value;
                            updSatisCmd.ExecuteNonQuery();
                        }
                    }
                }

                MessageBox.Show("Randevu başarıyla güncellendi.");
                txtRandevuAdSoyad.Clear(); txtRandevuTelefon.Clear(); txtRandevuNotu.Clear();
                _guncellenecekRandevuId = null; _guncellenecekSatisId = null;
                _silinecekRandevuId = null; _silinecekSatisId = null;
                lblRandevuSeciliArac.Text = "Seçili Araç: Yok";
                RandevuListeleriniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Randevu güncellenirken hata oluştu: " + ex.Message); }
        }

        private void btnRandevuSil_Click(object sender, EventArgs e)
        {
            if (!_silinecekSatisId.HasValue && !_silinecekRandevuId.HasValue)
            { MessageBox.Show("Önce üstteki Randevulu Araçlar listesinden silinecek randevuyu seç."); return; }

            var onay = MessageBox.Show(
            "Seçili randevuyu silmek ve aracın randevu durumunu 'Randevu Yok' yapmak istiyor musun?",
            "Randevu Silme Onayı",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Warning);

            if (onay != DialogResult.Yes) return;

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();

                    int? hedefSatisId = _silinecekSatisId;
                    if (!hedefSatisId.HasValue && _silinecekRandevuId.HasValue)
                    {
                        using (var getSatisCmd = new SqlCommand(
                        "SELECT TOP 1 Satis_id FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Arac_Randevu_id", baglanti))
                        {
                            getSatisCmd.Parameters.Add("@Arac_Randevu_id", SqlDbType.Int).Value = _silinecekRandevuId.Value;
                            var res = getSatisCmd.ExecuteScalar();
                            if (res != null && res != DBNull.Value) hedefSatisId = Convert.ToInt32(res);
                        }
                    }

                    using (var delCmd = new SqlCommand(
                    _silinecekRandevuId.HasValue
                    ? "DELETE FROM dbo.Arac_Randevu WHERE Arac_Randevu_id = @Id"
                    : "DELETE FROM dbo.Arac_Randevu WHERE Satis_id = @Id", baglanti))
                    {
                        delCmd.Parameters.Add("@Id", SqlDbType.Int).Value = _silinecekRandevuId ?? hedefSatisId.Value;
                        delCmd.ExecuteNonQuery();
                    }

                    if (hedefSatisId.HasValue)
                    {
                        using (var updCmd = new SqlCommand(
                        "UPDATE dbo.Arac_Satis SET Randevulu = 'Randevu Yok' WHERE Satis_id = @Satis_id", baglanti))
                        {
                            updCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value;
                            updCmd.ExecuteNonQuery();
                        }
                    }
                }

                MessageBox.Show("Randevu silindi ve araç durumu 'Randevu Yok' olarak güncellendi.");
                txtRandevuAdSoyad.Clear(); txtRandevuTelefon.Clear(); txtRandevuNotu.Clear();
                _silinecekRandevuId = null; _silinecekSatisId = null;
                _guncellenecekRandevuId = null; _guncellenecekSatisId = null;
                lblRandevuSeciliArac.Text = "Seçili Araç: Yok";
                RandevuListeleriniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Randevu silinirken hata oluştu: " + ex.Message); }
        }

        private bool KolonVarMi(SqlConnection baglanti, string tabloAdi, string kolonAdi)
        {
            using (var cmd = new SqlCommand(
            "SELECT CASE WHEN COL_LENGTH('dbo.' + QUOTENAME(@Tablo), @Kolon) IS NOT NULL THEN 1 ELSE 0 END", baglanti))
            {
                cmd.Parameters.Add("@Tablo", SqlDbType.NVarChar, 128).Value = tabloAdi;
                cmd.Parameters.Add("@Kolon", SqlDbType.NVarChar, 128).Value = kolonAdi;
                return Convert.ToInt32(cmd.ExecuteScalar()) == 1;
            }
        }

        private int? SiradakiRandevuIdGetir(SqlConnection baglanti)
        {
            string[] adaylar = { "Randevu", "Randevular", "randevu", "randevular" };
            string randevuTablo = null;

            foreach (var t in adaylar)
            {
                using (var cmd = new SqlCommand("SELECT CASE WHEN OBJECT_ID(@TabloAdi, 'U') IS NOT NULL THEN 1 ELSE 0 END", baglanti))
                {
                    cmd.Parameters.Add("@TabloAdi", SqlDbType.NVarChar, 128).Value = "dbo." + t;
                    if (Convert.ToInt32(cmd.ExecuteScalar()) == 1) { randevuTablo = t; break; }
                }
            }

            if (string.IsNullOrEmpty(randevuTablo)) return null;

            var dt = new DataTable();
            using (var da = new SqlDataAdapter($"SELECT * FROM dbo.[{randevuTablo}]", baglanti)) da.Fill(dt);

            if (dt.Rows.Count == 0) return null;

            string pkCol = dt.Columns[0].ColumnName;
            var ids = dt.Rows.Cast<DataRow>()
            .Where(row => row[pkCol] != DBNull.Value)
            .Select(row => Convert.ToInt32(row[pkCol]))
            .OrderBy(val => val)
            .ToList();

            if (ids.Count == 0) return null;

            int mevcutSayi;
            using (var cntCmd = new SqlCommand("SELECT COUNT(*) FROM dbo.Arac_Randevu", baglanti))
                mevcutSayi = Convert.ToInt32(cntCmd.ExecuteScalar());

            return ids[mevcutSayi % ids.Count];
        }

        private string MusteriTablosunuBul(SqlConnection baglanti)
        {
            string[] adaylar = { "musteri", "Musteriler", "Musteri", "musteriler" };
            foreach (var t in adaylar)
            {
                using (var cmd = new SqlCommand("SELECT CASE WHEN OBJECT_ID(@TabloAdi, 'U') IS NOT NULL THEN 1 ELSE 0 END", baglanti))
                {
                    cmd.Parameters.Add("@TabloAdi", SqlDbType.NVarChar, 128).Value = "dbo." + t;
                    if (Convert.ToInt32(cmd.ExecuteScalar()) == 1) return t;
                }
            }
            return null;
        }

        private int MusteriGetirVeyaEkle(SqlConnection baglanti, string musteriTablo, string ad, string soyad, string tel)
        {
            var semasi = new DataTable();
            using (var da = new SqlDataAdapter($"SELECT TOP 1 * FROM dbo.[{musteriTablo}]", baglanti))
                da.FillSchema(semasi, SchemaType.Source);

            string pkCol = semasi.PrimaryKey.Length > 0 ? semasi.PrimaryKey[0].ColumnName : semasi.Columns[0].ColumnName;

            string adCol = semasi.Columns.Cast<DataColumn>()
            .FirstOrDefault(c => c.ColumnName != pkCol &&
            (c.ColumnName.IndexOf("ad", StringComparison.OrdinalIgnoreCase) >= 0 ||
            c.ColumnName.IndexOf("isim", StringComparison.OrdinalIgnoreCase) >= 0) &&
            c.ColumnName.IndexOf("soy", StringComparison.OrdinalIgnoreCase) < 0)?.ColumnName;

            string soyadCol = semasi.Columns.Cast<DataColumn>()
            .FirstOrDefault(c => c.ColumnName != pkCol && c.ColumnName.IndexOf("soy", StringComparison.OrdinalIgnoreCase) >= 0)?.ColumnName;

            string telCol = semasi.Columns.Cast<DataColumn>()
            .FirstOrDefault(c => c.ColumnName != pkCol &&
            (c.ColumnName.IndexOf("tel", StringComparison.OrdinalIgnoreCase) >= 0 ||
            c.ColumnName.IndexOf("num", StringComparison.OrdinalIgnoreCase) >= 0 ||
            c.ColumnName.IndexOf("iletisim", StringComparison.OrdinalIgnoreCase) >= 0 ||
            c.ColumnName.IndexOf("gsm", StringComparison.OrdinalIgnoreCase) >= 0 ||
            c.ColumnName.IndexOf("cep", StringComparison.OrdinalIgnoreCase) >= 0))?.ColumnName;

            if (!string.IsNullOrEmpty(adCol) && !string.IsNullOrEmpty(soyadCol))
            {
                string checkSql = $"SELECT TOP 1 [{pkCol}] FROM dbo.[{musteriTablo}] WHERE [{adCol}] = @Ad AND [{soyadCol}] = @Soyad";
                using (var checkCmd = new SqlCommand(checkSql, baglanti))
                {
                    checkCmd.Parameters.Add("@Ad", SqlDbType.NVarChar, 100).Value = ad;
                    checkCmd.Parameters.Add("@Soyad", SqlDbType.NVarChar, 100).Value = soyad;
                    var existing = checkCmd.ExecuteScalar();
                    if (existing != null && existing != DBNull.Value) return Convert.ToInt32(existing);
                }
            }

            var cols = new List<string>();
            var vals = new List<string>();
            var insCmd = new SqlCommand { Connection = baglanti };

            if (!string.IsNullOrEmpty(adCol)) { cols.Add($"[{adCol}]"); vals.Add("@Ad"); insCmd.Parameters.Add("@Ad", SqlDbType.NVarChar, 100).Value = ad; }
            if (!string.IsNullOrEmpty(soyadCol)) { cols.Add($"[{soyadCol}]"); vals.Add("@Soyad"); insCmd.Parameters.Add("@Soyad", SqlDbType.NVarChar, 100).Value = soyad; }
            if (!string.IsNullOrEmpty(telCol)) { cols.Add($"[{telCol}]"); vals.Add("@Tel"); insCmd.Parameters.Add("@Tel", SqlDbType.NVarChar, 50).Value = tel; }

            if (cols.Count == 0)
            {
                using (var fallbackCmd = new SqlCommand($"SELECT TOP 1 [{pkCol}] FROM dbo.[{musteriTablo}]", baglanti))
                {
                    var idObj = fallbackCmd.ExecuteScalar();
                    if (idObj != null && idObj != DBNull.Value) return Convert.ToInt32(idObj);
                }
                throw new Exception("Müşteri tablosuna eklenecek uygun sütun bulunamadı.");
            }

            insCmd.CommandText = $"INSERT INTO dbo.[{musteriTablo}] ({string.Join(", ", cols)}) VALUES ({string.Join(", ", vals)}); SELECT CAST(SCOPE_IDENTITY() AS INT);";
            using (insCmd)
            {
                var newId = insCmd.ExecuteScalar();
                return Convert.ToInt32(newId);
            }
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            GorselVeYerlesimAyarlariniUygula();
            ilanpanel.Visible = false; ilanEklePanel.Visible = false;
            ilanGuncellePanel.Visible = false; randevuPanel.Visible = false; hasarPanel.Visible = false;
            if (takasPanel != null) takasPanel.Visible = false;
            if (hareketPanel != null) hareketPanel.Visible = false;
            if (raporPanel != null) raporPanel.Visible = false;
            if (tumIlanlarPanel != null) tumIlanlarPanel.Visible = false;
            mainpanel.Visible = true; mainpanel.BringToFront();
            _p = mainpanel;
            PanelIceriginiOrtala(mainpanel);
        }

        private void dgvGuncelleIlanlar_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;

            var idVal = dgvGuncelleIlanlar.Rows[e.RowIndex].Cells["Satis_id"].Value;
            if (idVal == null || idVal == DBNull.Value) return;

            IlanDetayiniFormaDoldur(Convert.ToInt32(idVal));
        }

        private void btnKaydet_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtModel.Text))
            { MessageBox.Show("Model alanı boş bırakılamaz."); return; }

            if (cmbMarka.SelectedValue == null || cmbVites.SelectedValue == null || cmbYakit.SelectedValue == null ||
            cmbKaroseri.SelectedValue == null || cmbHasar.SelectedValue == null || cmbSube.SelectedValue == null ||
            cmbMensei.SelectedValue == null || cmbTakas.SelectedValue == null || cmbKimden.SelectedValue == null ||
            cmbRenk.SelectedValue == null || cmbCekis.SelectedValue == null || cmbDurum.SelectedValue == null)
            { MessageBox.Show("Tüm seçim kutularından değer seçildiğinden emin ol."); return; }

            if (!int.TryParse(txtKm.Text.Trim(), out int km) ||
            !int.TryParse(txtYil.Text.Trim(), out int yil) ||
            !int.TryParse(txtBeygir.Text.Trim(), out int beygir) ||
            !int.TryParse(txtMotorCc.Text.Trim(), out int motorCc) ||
            !decimal.TryParse(txtFiyat.Text.Trim(), out decimal fiyat))
            { MessageBox.Show("Yıl, KM, Beygir, Motor (CC) ve Fiyat alanlarına geçerli sayı gir."); return; }

            if (!SayisalAlanlarGecerliMi(km, yil, beygir, motorCc, fiyat)) return;

            try
            {
                int yeniId;
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_Insert", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Arac_Marka", SqlDbType.Int).Value = Convert.ToInt32(cmbMarka.SelectedValue);
                    komut.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = txtModel.Text.Trim();
                    komut.Parameters.Add("@Arac_Vites", SqlDbType.Int).Value = Convert.ToInt32(cmbVites.SelectedValue);
                    komut.Parameters.Add("@Arac_Yakit", SqlDbType.Int).Value = Convert.ToInt32(cmbYakit.SelectedValue);
                    komut.Parameters.Add("@Arac_Karoseri", SqlDbType.Int).Value = Convert.ToInt32(cmbKaroseri.SelectedValue);
                    komut.Parameters.Add("@Hasar_Kaydi", SqlDbType.Int).Value = Convert.ToInt32(cmbHasar.SelectedValue);
                    komut.Parameters.Add("@Arac_konumu", SqlDbType.Int).Value = Convert.ToInt32(cmbSube.SelectedValue);
                    komut.Parameters.Add("@Arac_Mensei", SqlDbType.Int).Value = Convert.ToInt32(cmbMensei.SelectedValue);
                    komut.Parameters.Add("@Arac_Kilometre", SqlDbType.Int).Value = km;
                    komut.Parameters.Add("@Arac_Yil", SqlDbType.Int).Value = yil;
                    komut.Parameters.Add("@Arac_Takas", SqlDbType.Int).Value = Convert.ToInt32(cmbTakas.SelectedValue);
                    komut.Parameters.Add("@Arac_Kimden", SqlDbType.Int).Value = Convert.ToInt32(cmbKimden.SelectedValue);
                    komut.Parameters.Add("@Arac_Renk", SqlDbType.Int).Value = Convert.ToInt32(cmbRenk.SelectedValue);
                    komut.Parameters.Add("@Arac_Cekis", SqlDbType.Int).Value = Convert.ToInt32(cmbCekis.SelectedValue);
                    komut.Parameters.Add("@Arac_Durum", SqlDbType.Int).Value = Convert.ToInt32(cmbDurum.SelectedValue);

                    var pFiyat = komut.Parameters.Add("@Arac_Fiyat", SqlDbType.Decimal);
                    pFiyat.Precision = 12; pFiyat.Scale = 0; pFiyat.Value = fiyat;

                    komut.Parameters.Add("@Arac_Beygir", SqlDbType.Int).Value = beygir;
                    komut.Parameters.Add("@Arac_Motor_Hacim_Cc", SqlDbType.Int).Value = motorCc;
                    komut.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = "Randevu Yok";
                    var plaka = string.IsNullOrWhiteSpace(txtPlaka.Text) ? (object)DBNull.Value : txtPlaka.Text.Trim().ToUpper();
                    komut.Parameters.Add("@Plaka_No", SqlDbType.NVarChar, 20).Value = plaka;

                    baglanti.Open();
                    yeniId = Convert.ToInt32(komut.ExecuteScalar());

                    if (km == 0) SifirKmHasarKaydiYaz(baglanti, yeniId, cmbMarka.Text, txtModel.Text.Trim());
                }

                MessageBox.Show(km == 0
                ? "0 KM ilan eklendi ve hasar kaydı otomatik 'Hatasız / Hayır / 0 TL' olarak işlendi."
                : "İlan başarıyla eklendi (Durum: Randevu Yok).");
                txtModel.Clear();
                txtPlaka.Clear();
                GeriDon();
            }
            catch (Exception ex) { MessageBox.Show("Kayıt hatası: " + ex.Message); }
        }
        private void PanelAc(Panel h, bool k = true)
        {
            if (h == null || h == _p) return;
            if (k && _p != null) { _g1.Push(_p); _g2.Clear(); }
            foreach (Control c in this.Controls) if (c is Panel x) x.Visible = false;
            PanelStiliniUygula(h);
            h.Visible = true; h.BringToFront();
            PanelIceriginiOrtala(h);
            _p = h;
        }

        private void GeriDon() { if (_g1.Count == 0) return; if (_p != null) _g2.Push(_p); var o = _g1.Pop(); PanelAc(o, false); }

        private void IleriGit() { if (_g2.Count == 0) return; if (_p != null) _g1.Push(_p); var s = _g2.Pop(); PanelAc(s, false); }

        private void GuncelleListesiniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("SELECT * FROM dbo.vw_Arac_Satis_Detay", baglanti))
                {
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvGuncelleIlanlar.DataSource = dt;
                }
            }
            catch (Exception ex) { MessageBox.Show("İlan listesi yüklenemedi: " + ex.Message); }
        }

        private void IlanDetayiniFormaDoldur(int satisId)
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("SELECT TOP 1 * FROM dbo.Arac_Satis WHERE Satis_id = @Satis_id", baglanti))
                {
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();

                    using (var dr = komut.ExecuteReader())
                    {
                        if (!dr.Read()) { MessageBox.Show("Seçilen ilan bulunamadı."); return; }

                        _seciliSatisId = satisId;
                        lblSeciliSatisId.Text = $"Seçili İlan ID: {satisId}";

                        cmbGuncelleMarka.SelectedValue = Convert.ToInt32(dr["Arac_Marka"]);
                        txtGuncelleModel.Text = dr["Arac_Model"].ToString();
                        cmbGuncelleVites.SelectedValue = Convert.ToInt32(dr["Arac_Vites"]);
                        cmbGuncelleYakit.SelectedValue = Convert.ToInt32(dr["Arac_Yakit"]);
                        cmbGuncelleKaroseri.SelectedValue = Convert.ToInt32(dr["Arac_Karoseri"]);
                        cmbGuncelleHasar.SelectedValue = Convert.ToInt32(dr["Hasar_Kaydi"]);
                        cmbGuncelleSube.SelectedValue = Convert.ToInt32(dr["Arac_konumu"]);
                        cmbGuncelleMensei.SelectedValue = Convert.ToInt32(dr["Arac_Mensei"]);
                        txtGuncelleKm.Text = dr["Arac_Kilometre"].ToString();
                        txtGuncelleYil.Text = dr["Arac_Yil"].ToString();
                        cmbGuncelleTakas.SelectedValue = Convert.ToInt32(dr["Arac_Takas"]);
                        cmbGuncelleKimden.SelectedValue = Convert.ToInt32(dr["Arac_Kimden"]);
                        cmbGuncelleRenk.SelectedValue = Convert.ToInt32(dr["Arac_Renk"]);
                        cmbGuncelleCekis.SelectedValue = Convert.ToInt32(dr["Arac_Cekis"]);
                        cmbGuncelleDurum.SelectedValue = Convert.ToInt32(dr["Arac_Durum"]);
                        txtGuncelleFiyat.Text = dr["Arac_Fiyat"].ToString();
                        txtGuncelleBeygir.Text = dr["Arac_Beygir"].ToString();
                        txtGuncelleMotorCc.Text = dr["Arac_Motor_Hacim_Cc"].ToString();
                        txtGuncelleRandevulu.Text = dr["Randevulu"].ToString();
                    }
                }

                // Plaka bilgisini SP ile getir
                txtGuncellePlaka.Text = "";
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Plaka_SelectBySatisId", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();
                    using (var pr = komut.ExecuteReader())
                    {
                        if (pr.Read())
                            txtGuncellePlaka.Text = pr["Plaka_No"] == DBNull.Value ? "" : pr["Plaka_No"].ToString();
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("İlan detayları çekilirken hata oluştu: " + ex.Message); }
        }

        private void btnGuncelleIlanSil_Click(object sender, EventArgs e)
        {
            if (!_seciliSatisId.HasValue) { MessageBox.Show("Once yukaridaki listeden kaldirmak istedigin ilana tikla."); return; }
            int satisId = _seciliSatisId.Value;

            var onay = MessageBox.Show(
                $"{satisId} numarali ilani kalici olarak kaldirmak istedigine emin misin?",
                "Ilan Kaldirma Onayi",
                MessageBoxButtons.YesNo,
                MessageBoxIcon.Warning);
            if (onay != DialogResult.Yes) return;

            try
            {
                int etkilenen;
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_Delete", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();
                    etkilenen = komut.ExecuteNonQuery();
                }

                if (etkilenen > 0)
                {
                    MessageBox.Show("Ilan basariyla kaldirildi.");
                    _seciliSatisId = null;
                    lblSeciliSatisId.Text = "Secili ilan: Yok (Listeden bir ilana tikla)";
                    GuncelleListesiniYukle();
                }
                else MessageBox.Show("Bu ID'ye ait silinecek ilan bulunamadi.");
            }
            catch (SqlException ex) when (ex.Number == 547)
            {
                var kademeliOnay = MessageBox.Show(
                    "Bu ilana bagli randevu, hasar, takas veya plaka kayitlari bulunuyor.\nBagli kayitlarla birlikte ilani komple silmek ister misin?",
                    "Bagli Kayitlar Bulundu",
                    MessageBoxButtons.YesNo,
                    MessageBoxIcon.Warning);
                if (kademeliOnay != DialogResult.Yes) { MessageBox.Show("Ilan bagli kayitlar bulundugu icin silinmedi."); return; }
                try
                {
                    using (var baglanti = new SqlConnection(_baglantiCumlesi))
                    using (var komut = new SqlCommand("dbo.sp_Arac_Satis_DeleteCascade", baglanti))
                    {
                        komut.CommandType = CommandType.StoredProcedure;
                        komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                        baglanti.Open();
                        komut.ExecuteNonQuery();
                    }
                    MessageBox.Show("Ilan ve bagli kayitlar basariyla kaldirildi.");
                    _seciliSatisId = null;
                    lblSeciliSatisId.Text = "Secili ilan: Yok (Listeden bir ilana tikla)";
                    GuncelleListesiniYukle();
                }
                catch (Exception kademeEx) { MessageBox.Show("Kademeli silme sirasinda hata olustu: " + kademeEx.Message); }
            }
            catch (Exception ex) { MessageBox.Show("Silme hatasi: " + ex.Message); }
        }

        private void btnGuncelleKaydet_Click(object sender, EventArgs e)
        {
            if (!_seciliSatisId.HasValue) { MessageBox.Show("Once yukaridaki listeden guncellemek istedigin ilana tikla."); return; }

            if (string.IsNullOrWhiteSpace(txtGuncelleModel.Text) || string.IsNullOrWhiteSpace(txtGuncelleRandevulu.Text))
            { MessageBox.Show("Model ve Randevu alanlari bos birakilamaz."); return; }

            if (cmbGuncelleMarka.SelectedValue == null || cmbGuncelleVites.SelectedValue == null || cmbGuncelleYakit.SelectedValue == null ||
            cmbGuncelleKaroseri.SelectedValue == null || cmbGuncelleHasar.SelectedValue == null || cmbGuncelleSube.SelectedValue == null ||
            cmbGuncelleMensei.SelectedValue == null || cmbGuncelleTakas.SelectedValue == null || cmbGuncelleKimden.SelectedValue == null ||
            cmbGuncelleRenk.SelectedValue == null || cmbGuncelleCekis.SelectedValue == null || cmbGuncelleDurum.SelectedValue == null)
            { MessageBox.Show("Tum secim kutularindan deger secildiginden emin ol."); return; }

            if (!int.TryParse(txtGuncelleKm.Text.Trim(), out int km) ||
            !int.TryParse(txtGuncelleYil.Text.Trim(), out int yil) ||
            !int.TryParse(txtGuncelleBeygir.Text.Trim(), out int beygir) ||
            !int.TryParse(txtGuncelleMotorCc.Text.Trim(), out int motorCc) ||
            !decimal.TryParse(txtGuncelleFiyat.Text.Trim(), out decimal fiyat))
            { MessageBox.Show("Yil, KM, Beygir, Motor CC ve Fiyat alanlarina gecerli sayi gir."); return; }

            if (!SayisalAlanlarGecerliMi(km, yil, beygir, motorCc, fiyat)) return;

            string secilenDurum = (cmbGuncelleDurum.Text ?? "").Trim();
            int secilenDurumId = 0;
            object sv = cmbGuncelleDurum.SelectedValue;
            if (sv != null && sv != DBNull.Value)
            {
                if (sv is int) secilenDurumId = (int)sv;
                else if (sv is DataRowView drv)
                {
                    var col = cmbGuncelleDurum.ValueMember;
                    if (!string.IsNullOrWhiteSpace(col) && drv.Row.Table.Columns.Contains(col))
                        int.TryParse(drv.Row[col].ToString(), out secilenDurumId);
                    else if (drv.Row.Table.Columns.Count > 0)
                        int.TryParse(drv.Row[0].ToString(), out secilenDurumId);
                }
                else int.TryParse(sv.ToString(), out secilenDurumId);
            }
            bool satildiSecildi = secilenDurumId == 4
                               || secilenDurum.Equals("Satıldı", StringComparison.OrdinalIgnoreCase)
                               || secilenDurum.Equals("Satildi", StringComparison.OrdinalIgnoreCase)
                               || (secilenDurum.IndexOf("Sat", StringComparison.OrdinalIgnoreCase) >= 0
                                   && (secilenDurum.IndexOf("ld", StringComparison.OrdinalIgnoreCase) >= 0
                                       || secilenDurum.IndexOf("ıd", StringComparison.OrdinalIgnoreCase) >= 0
                                       || secilenDurum.IndexOf("id", StringComparison.OrdinalIgnoreCase) >= 0));

            if (satildiSecildi)
            {
                var satOnay = MessageBox.Show(
                $"{_seciliSatisId.Value} numarali ilan 'Satildi' olarak isaretlenecek.\nIlan otomatik kaldirilacak ve hareket/log kaydina 'Satildi' dusulecek.\nDevam edilsin mi?",
                "Satildi Onayi",
                MessageBoxButtons.YesNo,
                MessageBoxIcon.Question);
                if (satOnay != DialogResult.Yes) return;

                try
                {
                    using (var baglanti = new SqlConnection(_baglantiCumlesi))
                    using (var komut = new SqlCommand("dbo.sp_Arac_Satis_SatildiYap", baglanti))
                    {
                        komut.CommandType = CommandType.StoredProcedure;
                        komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _seciliSatisId.Value;
                        baglanti.Open();
                        komut.ExecuteNonQuery();
                    }
                    MessageBox.Show("Arac satildi olarak kaydedildi, ilan kaldirildi ve loglara 'Satildi' olarak dusuldu.");
                    _seciliSatisId = null;
                    GuncelleListesiniYukle();
                }
                catch (Exception ex) { MessageBox.Show("Satis islemi hatasi: " + ex.Message); }
                return;
            }

            var onay = MessageBox.Show(
            $"{_seciliSatisId.Value} numarali ilani guncellemek istediginizden emin misiniz?",
            "Guncelleme Onayi",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Question);

            if (onay != DialogResult.Yes) return;

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_Update", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _seciliSatisId.Value;
                    komut.Parameters.Add("@Arac_Marka", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleMarka.SelectedValue);
                    komut.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = txtGuncelleModel.Text.Trim();
                    komut.Parameters.Add("@Arac_Vites", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleVites.SelectedValue);
                    komut.Parameters.Add("@Arac_Yakit", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleYakit.SelectedValue);
                    komut.Parameters.Add("@Arac_Karoseri", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleKaroseri.SelectedValue);
                    komut.Parameters.Add("@Hasar_Kaydi", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleHasar.SelectedValue);
                    komut.Parameters.Add("@Arac_konumu", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleSube.SelectedValue);
                    komut.Parameters.Add("@Arac_Mensei", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleMensei.SelectedValue);
                    komut.Parameters.Add("@Arac_Kilometre", SqlDbType.Int).Value = km;
                    komut.Parameters.Add("@Arac_Yil", SqlDbType.Int).Value = yil;
                    komut.Parameters.Add("@Arac_Takas", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleTakas.SelectedValue);
                    komut.Parameters.Add("@Arac_Kimden", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleKimden.SelectedValue);
                    komut.Parameters.Add("@Arac_Renk", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleRenk.SelectedValue);
                    komut.Parameters.Add("@Arac_Cekis", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleCekis.SelectedValue);
                    komut.Parameters.Add("@Arac_Durum", SqlDbType.Int).Value = Convert.ToInt32(cmbGuncelleDurum.SelectedValue);

                    var pFiyat = komut.Parameters.Add("@Arac_Fiyat", SqlDbType.Decimal);
                    pFiyat.Precision = 12; pFiyat.Scale = 0; pFiyat.Value = fiyat;

                    komut.Parameters.Add("@Arac_Beygir", SqlDbType.Int).Value = beygir;
                    komut.Parameters.Add("@Arac_Motor_Hacim_Cc", SqlDbType.Int).Value = motorCc;
                    komut.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = txtGuncelleRandevulu.Text.Trim();
                    var plaka = string.IsNullOrWhiteSpace(txtGuncellePlaka.Text) ? (object)DBNull.Value : txtGuncellePlaka.Text.Trim().ToUpper();
                    komut.Parameters.Add("@Plaka_No", SqlDbType.NVarChar, 20).Value = plaka;

                    baglanti.Open();
                    komut.ExecuteNonQuery();

                    if (km == 0) SifirKmHasarKaydiYaz(baglanti, _seciliSatisId.Value, cmbGuncelleMarka.Text, txtGuncelleModel.Text.Trim());
                }

                MessageBox.Show("Ilan basariyla guncellendi.");
                GuncelleListesiniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Guncelleme hatasi: " + ex.Message); }
        }

        private void all_Click(object sender, EventArgs e)
        {
            if (tumIlanlarPanel == null || dgvTumIlanlar == null)
                TumIlanlarPaneliOlustur();
            TumIlanlarYukle();
            PanelAc(tumIlanlarPanel);
        }

        private void TumIlanlarPaneliOlustur()
        {
            tumIlanlarPanel = new Panel { Name = "tumIlanlarPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false, AutoScroll = true };

            var btnGeri = new Button { Text = "Geri", Location = new Point(12, 10), Size = new Size(75, 26) };
            btnGeri.Click += (s, e) => GeriDon();

            var lblBaslik = new Label
            {
                Text = "Tum Ilanlar (Filtrele / Ara)",
                Font = new Font("Segoe UI", 11, FontStyle.Bold),
                ForeColor = Color.White,
                AutoSize = true,
                Location = new Point(95, 13)
            };

            var lblAra = new Label { Text = "Hizli ara:", ForeColor = Color.White, AutoSize = true, Location = new Point(330, 15) };
            txtTumIlanAra = new TextBox { Location = new Point(390, 12), Size = new Size(220, 23), Anchor = AnchorStyles.Top | AnchorStyles.Left };
            txtTumIlanAra.TextChanged += (s, e) => TumIlanlariFiltrele();

            var btnYenile = new Button { Text = "Yenile", Location = new Point(620, 11), Size = new Size(70, 25) };
            btnYenile.Click += (s, e) => TumIlanlarYukle();

            var btnTemizle = new Button { Text = "Temizle", Location = new Point(695, 11), Size = new Size(70, 25) };
            btnTemizle.Click += (s, e) => TumIlanFiltreTemizle();

            lblTumIlanSayisi = new Label { Text = "Kayit: 0", ForeColor = Color.Gainsboro, AutoSize = true, Location = new Point(775, 16) };

            int y = 46;
            tumIlanlarPanel.Controls.Add(new Label { Text = "Marka:", ForeColor = Color.White, AutoSize = true, Location = new Point(12, y + 4) });
            cmbFiltreMarka = new ComboBox { Location = new Point(55, y), Size = new Size(120, 23), DropDownStyle = ComboBoxStyle.DropDownList };
            tumIlanlarPanel.Controls.Add(new Label { Text = "Model:", ForeColor = Color.White, AutoSize = true, Location = new Point(185, y + 4) });
            txtFiltreModel = new TextBox { Location = new Point(230, y), Size = new Size(120, 23) };
            tumIlanlarPanel.Controls.Add(new Label { Text = "Durum:", ForeColor = Color.White, AutoSize = true, Location = new Point(360, y + 4) });
            cmbFiltreDurum = new ComboBox { Location = new Point(407, y), Size = new Size(115, 23), DropDownStyle = ComboBoxStyle.DropDownList };
            tumIlanlarPanel.Controls.Add(new Label { Text = "Yakit:", ForeColor = Color.White, AutoSize = true, Location = new Point(532, y + 4) });
            cmbFiltreYakit = new ComboBox { Location = new Point(570, y), Size = new Size(100, 23), DropDownStyle = ComboBoxStyle.DropDownList };
            tumIlanlarPanel.Controls.Add(new Label { Text = "Vites:", ForeColor = Color.White, AutoSize = true, Location = new Point(680, y + 4) });
            cmbFiltreVites = new ComboBox { Location = new Point(717, y), Size = new Size(100, 23), DropDownStyle = ComboBoxStyle.DropDownList };
            tumIlanlarPanel.Controls.Add(new Label { Text = "Kasa:", ForeColor = Color.White, AutoSize = true, Location = new Point(827, y + 4) });
            cmbFiltreKaroseri = new ComboBox { Location = new Point(863, y), Size = new Size(120, 23), DropDownStyle = ComboBoxStyle.DropDownList };

            int y2 = 76;
            tumIlanlarPanel.Controls.Add(new Label { Text = "Fiyat:", ForeColor = Color.White, AutoSize = true, Location = new Point(12, y2 + 4) });
            txtFiyatMin = new TextBox { Location = new Point(55, y2), Size = new Size(80, 23) };
            tumIlanlarPanel.Controls.Add(new Label { Text = "-", ForeColor = Color.White, AutoSize = true, Location = new Point(138, y2 + 4) });
            txtFiyatMax = new TextBox { Location = new Point(150, y2), Size = new Size(80, 23) };
            tumIlanlarPanel.Controls.Add(new Label { Text = "Yil:", ForeColor = Color.White, AutoSize = true, Location = new Point(250, y2 + 4) });
            txtYilMin = new TextBox { Location = new Point(275, y2), Size = new Size(55, 23) };
            tumIlanlarPanel.Controls.Add(new Label { Text = "-", ForeColor = Color.White, AutoSize = true, Location = new Point(333, y2 + 4) });
            txtYilMax = new TextBox { Location = new Point(345, y2), Size = new Size(55, 23) };
            tumIlanlarPanel.Controls.Add(new Label { Text = "KM:", ForeColor = Color.White, AutoSize = true, Location = new Point(420, y2 + 4) });
            txtKmMin = new TextBox { Location = new Point(450, y2), Size = new Size(80, 23) };
            tumIlanlarPanel.Controls.Add(new Label { Text = "-", ForeColor = Color.White, AutoSize = true, Location = new Point(533, y2 + 4) });
            txtKmMax = new TextBox { Location = new Point(545, y2), Size = new Size(80, 23) };

            var btnUygula = new Button { Text = "Filtrele", Location = new Point(645, y2 - 1), Size = new Size(85, 25) };
            btnUygula.Click += (s, e) => TumIlanlariFiltrele();

            foreach (var cb in new[] { cmbFiltreMarka, cmbFiltreDurum, cmbFiltreYakit, cmbFiltreVites, cmbFiltreKaroseri })
                cb.SelectedIndexChanged += (s, e) => TumIlanlariFiltrele();
            foreach (var tb in new[] { txtFiltreModel, txtFiyatMin, txtFiyatMax, txtYilMin, txtYilMax, txtKmMin, txtKmMax })
                tb.TextChanged += (s, e) => TumIlanlariFiltrele();

            dgvTumIlanlar = new DataGridView
            {
                Name = "dgvTumIlanlar",
                Location = new Point(12, 110),
                Size = new Size(1180, 600),
                Anchor = AnchorStyles.Top | AnchorStyles.Bottom | AnchorStyles.Left | AnchorStyles.Right,
                ReadOnly = true,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill,
                AllowUserToAddRows = false,
                AllowUserToDeleteRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false
            };
            DataGridViewAyarla(dgvTumIlanlar, "satis");

            tumIlanlarPanel.Controls.AddRange(new Control[] {
                btnGeri, lblBaslik, lblAra, txtTumIlanAra, btnYenile, btnTemizle, lblTumIlanSayisi,
                cmbFiltreMarka, txtFiltreModel, cmbFiltreDurum, cmbFiltreYakit, cmbFiltreVites, cmbFiltreKaroseri,
                txtFiyatMin, txtFiyatMax, txtYilMin, txtYilMax, txtKmMin, txtKmMax, btnUygula, dgvTumIlanlar
            });
            this.Controls.Add(tumIlanlarPanel);
        }

        private void TumIlanlarYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_TumIlanlar_Select", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    var da = new SqlDataAdapter(komut);
                    _tumIlanlarDt = new DataTable();
                    da.Fill(_tumIlanlarDt);
                }
                TumIlanFiltreleriniDoldur();
                dgvTumIlanlar.DataSource = _tumIlanlarDt;
                TumIlanlariFiltrele();
            }
            catch (Exception ex) { MessageBox.Show("Tum ilanlar yuklenemedi: " + ex.Message); }
        }

        private void TumIlanFiltreleriniDoldur()
        {
            Action<ComboBox, string> Doldur = (cb, kolon) =>
            {
                if (cb == null || _tumIlanlarDt == null || !_tumIlanlarDt.Columns.Contains(kolon)) return;
                string onceki = cb.SelectedItem == null ? null : cb.SelectedItem.ToString();
                var values = _tumIlanlarDt.AsEnumerable()
                    .Select(r => r[kolon] == null ? null : r[kolon].ToString().Trim())
                    .Where(v => !string.IsNullOrWhiteSpace(v))
                    .Distinct().OrderBy(v => v).ToList();
                cb.BeginUpdate();
                cb.Items.Clear();
                cb.Items.Add("Tumu");
                foreach (var v in values) cb.Items.Add(v);
                if (!string.IsNullOrEmpty(onceki) && cb.Items.Contains(onceki)) cb.SelectedItem = onceki;
                else cb.SelectedIndex = 0;
                cb.EndUpdate();
            };
            Doldur(cmbFiltreMarka, "Marka");
            Doldur(cmbFiltreDurum, "Durum");
            Doldur(cmbFiltreYakit, "Yakit");
            Doldur(cmbFiltreVites, "Vites");
            Doldur(cmbFiltreKaroseri, "Karoseri");
        }

        private void TumIlanFiltreTemizle()
        {
            if (txtTumIlanAra != null) txtTumIlanAra.Text = "";
            if (txtFiltreModel != null) txtFiltreModel.Text = "";
            if (txtFiyatMin != null) txtFiyatMin.Text = "";
            if (txtFiyatMax != null) txtFiyatMax.Text = "";
            if (txtYilMin != null) txtYilMin.Text = "";
            if (txtYilMax != null) txtYilMax.Text = "";
            if (txtKmMin != null) txtKmMin.Text = "";
            if (txtKmMax != null) txtKmMax.Text = "";
            foreach (var cb in new[] { cmbFiltreMarka, cmbFiltreDurum, cmbFiltreYakit, cmbFiltreVites, cmbFiltreKaroseri })
                if (cb != null && cb.Items.Count > 0) cb.SelectedIndex = 0;
            TumIlanlariFiltrele();
        }

        private void TumIlanlariFiltrele()
        {
            if (_tumIlanlarDt == null) return;
            var dv = _tumIlanlarDt.DefaultView;
            var parts = new List<string>();
            Func<string, string> Esc = v => (v ?? "").Replace("'", "''").Replace("[", "[[]").Replace("%", "[%]").Replace("*", "[*]");
            Action<ComboBox, string> Esit = (cb, kolon) =>
            {
                if (cb == null || cb.SelectedIndex <= 0) return;
                var val = cb.SelectedItem == null ? null : cb.SelectedItem.ToString();
                if (!string.IsNullOrWhiteSpace(val)) parts.Add(string.Format("[{0}] = '{1}'", kolon, Esc(val)));
            };
            Action<TextBox, string> Icerir = (tb, kolon) =>
            {
                if (tb == null) return;
                var val = tb.Text.Trim();
                if (!string.IsNullOrWhiteSpace(val)) parts.Add(string.Format("Convert([{0}], 'System.String') LIKE '%{1}%'", kolon, Esc(val)));
            };
            Action<TextBox, TextBox, string> Aralik = (minTb, maxTb, kolon) =>
            {
                decimal minV, maxV;
                if (minTb != null && decimal.TryParse(minTb.Text.Trim(), out minV)) parts.Add(string.Format("Convert([{0}], 'System.Decimal') >= {1}", kolon, minV.ToString(System.Globalization.CultureInfo.InvariantCulture)));
                if (maxTb != null && decimal.TryParse(maxTb.Text.Trim(), out maxV)) parts.Add(string.Format("Convert([{0}], 'System.Decimal') <= {1}", kolon, maxV.ToString(System.Globalization.CultureInfo.InvariantCulture)));
            };
            Esit(cmbFiltreMarka, "Marka"); Esit(cmbFiltreDurum, "Durum"); Esit(cmbFiltreYakit, "Yakit"); Esit(cmbFiltreVites, "Vites"); Esit(cmbFiltreKaroseri, "Karoseri");
            Icerir(txtFiltreModel, "Model");
            Aralik(txtFiyatMin, txtFiyatMax, "Fiyat"); Aralik(txtYilMin, txtYilMax, "Yil"); Aralik(txtKmMin, txtKmMax, "Kilometre");
            var ara = txtTumIlanAra == null ? null : txtTumIlanAra.Text.Trim();
            if (!string.IsNullOrWhiteSpace(ara))
            {
                var a = Esc(ara);
                var cols = new[] { "Plaka", "Marka", "Model", "Durum", "Yakit", "Vites", "Karoseri", "Renk", "Mensei", "Cekis", "Takas", "Kimden", "Sube", "Hasar_Kaydi", "Randevulu", "Hasar_Aciklamasi", "Yil", "Kilometre", "Fiyat", "Beygir", "Motor_Cc", "Tramer_Tutari", "Satis_id" };
                var qParts = new List<string>();
                foreach (var c in cols) if (_tumIlanlarDt.Columns.Contains(c)) qParts.Add(string.Format("Convert([{0}], 'System.String') LIKE '%{1}%'", c, a));
                if (qParts.Count > 0) parts.Add("(" + string.Join(" OR ", qParts) + ")");
            }
            try { dv.RowFilter = string.Join(" AND ", parts); } catch { dv.RowFilter = ""; }
            if (lblTumIlanSayisi != null) lblTumIlanSayisi.Text = "Kayit: " + dv.Count.ToString() + " / " + _tumIlanlarDt.Rows.Count.ToString();
        }
        private void btnGeri_Click(object sender, EventArgs e) { GeriDon(); }

        private void btnIleri_Click(object sender, EventArgs e) { IleriGit(); }

        private void sales_Click(object sender, EventArgs e) { PanelAc(ilanpanel); }

        private void add_Click(object sender, EventArgs e)
        {
            SecenekleriYukle(
            cmbMarka, cmbVites, cmbYakit, cmbKaroseri, cmbHasar, cmbSube,
            cmbMensei, cmbTakas, cmbKimden, cmbRenk, cmbCekis, cmbDurum);
            PanelAc(ilanEklePanel);
        }

        private void check_Click(object sender, EventArgs e) { IlanKontrolOzetiGoster(); }

        private void update_Click(object sender, EventArgs e)
        {
            _seciliSatisId = null;
            lblSeciliSatisId.Text = "Seçili İlan: Yok (Listeden bir ilana tıkla)";
            SecenekleriYukle(
            cmbGuncelleMarka, cmbGuncelleVites, cmbGuncelleYakit, cmbGuncelleKaroseri, cmbGuncelleHasar, cmbGuncelleSube,
            cmbGuncelleMensei, cmbGuncelleTakas, cmbGuncelleKimden, cmbGuncelleRenk, cmbGuncelleCekis, cmbGuncelleDurum);
            GuncelleListesiniYukle();
            PanelAc(ilanGuncellePanel);
        }

        private void sales_Click_1(object sender, EventArgs e) { PanelAc(ilanpanel); }

        private void tramer_Click(object sender, EventArgs e)
        {
            _hasarSeciliSatisId = null; _hasarSeciliHasarId = null;
            txtHasarMarka.Clear(); txtHasarModel.Clear(); txtHasarTramer.Text = "0"; txtHasarAciklama.Clear();
            cmbHasarAgirKaydi.SelectedIndex = 0;
            lblHasarSeciliArac.Text = "Seçili Araç: Yok (Üstteki listeden bir araca tıkla)";
            HasarListesiniYukle();
            PanelAc(hasarPanel);
        }

        private void randevu_Click(object sender, EventArgs e)
        {
            _randevuSeciliSatisId = null;
            _silinecekRandevuId = null; _silinecekSatisId = null;
            _guncellenecekRandevuId = null; _guncellenecekSatisId = null;
            lblRandevuSeciliArac.Text = "Seçili Araç: Yok";
            RandevuListeleriniYukle();
            PanelAc(randevuPanel);
        }

        private void rapor_Click(object sender, EventArgs e)
        {
            if (raporPanel == null || dgvRapor == null || cmbRaporTuru == null)
                RaporPaneliOlustur();
            if (cmbRaporTuru.Items.Count > 0 && cmbRaporTuru.SelectedIndex < 0)
                cmbRaporTuru.SelectedIndex = 0;
            RaporYukle();
            PanelAc(raporPanel);
        }

        private void RaporPaneliOlustur()
        {
            raporPanel = new Panel { Name = "raporPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            var btnGeri = new Button { Text = "Geri", Location = new Point(15, 10), Size = new Size(85, 26) };
            btnGeri.Click += (s2, e2) => GeriDon();

            var lblBaslik = new Label
            {
                Text = "Raporlar",
                Font = new Font("Segoe UI", 11, FontStyle.Bold),
                ForeColor = Color.White,
                AutoSize = true,
                Location = new Point(115, 13)
            };

            var lblSecim = new Label
            {
                Text = "Rapor türü:",
                ForeColor = Color.White,
                AutoSize = true,
                Location = new Point(15, 48)
            };

            cmbRaporTuru = new ComboBox
            {
                DropDownStyle = ComboBoxStyle.DropDownList,
                Location = new Point(90, 44),
                Size = new Size(360, 24)
            };
            cmbRaporTuru.Items.AddRange(new object[]
            {
                "En cok satilan arac (marka/model) - tek arac",
                "En pahali arac (tek)",
                "En ucuz arac (tek)",
                "En cok ilani olan arac (marka/model) - tek arac",
                "En cok takas istenen arac (tek)",
                "Marka bazli COK SATAN (ilk 10)",
                "Marka bazli AZ SATAN (ilk 10)",
                "Marka bazli EN COK BULUNAN (ilk 10)",
                "Marka bazli EN AZ BULUNAN (ilk 10)",
                "Karoseri/model EN COK BULUNAN (ilk 15)",
                "Karoseri/model EN AZ BULUNAN (ilk 15)"
            });
            cmbRaporTuru.SelectedIndex = 0;
            cmbRaporTuru.SelectedIndexChanged += (s, e) => RaporYukle();

            var btnGoster = new Button { Text = "Raporu Göster", Location = new Point(465, 43), Size = new Size(120, 26) };
            btnGoster.Click += (s, e) => RaporYukle();

            dgvRapor = new DataGridView
            {
                Location = new Point(15, 82),
                Size = new Size(1160, 640),
                ReadOnly = true,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill,
                AllowUserToAddRows = false,
                AllowUserToDeleteRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false
            };
            DataGridViewAyarla(dgvRapor);

            raporPanel.Controls.AddRange(new Control[] { btnGeri, lblBaslik, lblSecim, cmbRaporTuru, btnGoster, dgvRapor });
            this.Controls.Add(raporPanel);
        }

        private void RaporYukle()
        {
            if (cmbRaporTuru == null || dgvRapor == null) return;
            string proc;
            switch (cmbRaporTuru.SelectedIndex)
            {
                case 0: proc = "dbo.sp_Rapor_EnCokSatilanArac"; break;
                case 1: proc = "dbo.sp_Rapor_EnPahaliArac"; break;
                case 2: proc = "dbo.sp_Rapor_EnUcuzArac"; break;
                case 3: proc = "dbo.sp_Rapor_EnCokIlaniOlanArac"; break;
                case 4: proc = "dbo.sp_Rapor_EnCokTakasIstenenArac"; break;
                case 5: proc = "dbo.sp_Rapor_MarkaCokSatan"; break;
                case 6: proc = "dbo.sp_Rapor_MarkaAzSatan"; break;
                case 7: proc = "dbo.sp_Rapor_MarkaEnCokBulunan"; break;
                case 8: proc = "dbo.sp_Rapor_MarkaEnAzBulunan"; break;
                case 9: proc = "dbo.sp_Rapor_KaroseriModelEnCok"; break;
                case 10: proc = "dbo.sp_Rapor_KaroseriModelEnAz"; break;
                default: proc = "dbo.sp_Rapor_EnCokSatilanArac"; break;
            }

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand(proc, baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvRapor.DataSource = dt;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Rapor yüklenemedi: " + ex.Message);
            }
        }

        private void hareket_Click(object sender, EventArgs e)
        {
            if (hareketPanel == null || dgvHareketler == null)
                HareketPaneliOlustur();
            HareketListesiniYukle();
            PanelAc(hareketPanel);
        }

        private void HareketPaneliOlustur()
        {
            hareketPanel = new Panel { Name = "hareketPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            var btnGeri = new Button { Text = "Geri", Location = new Point(15, 10), Size = new Size(85, 26) };
            btnGeri.Click += (s2, e2) => GeriDon();

            var btnYenile = new Button { Text = "Yenile", Location = new Point(110, 10), Size = new Size(85, 26) };
            btnYenile.Click += (s, e) => HareketListesiniYukle();

            var lblBaslik = new Label
            {
                Text = "Satılan / Takaslanan / Alınan Araç Hareketleri",
                Font = new Font("Segoe UI", 11, FontStyle.Bold),
                ForeColor = Color.White,
                AutoSize = true,
                Location = new Point(210, 13)
            };

            var lblBilgi = new Label
            {
                Text = "Alım: İlan ekleme | Satış: Satıldı durumuna geçen/güncellenen kayıtlar | Takas: teklif durumu ve yerine gelen araç bilgisi | Hasar/Plaka/Fiyat dahil.",
                ForeColor = Color.Gainsboro,
                AutoSize = true,
                Location = new Point(15, 42)
            };

            dgvHareketler = new DataGridView
            {
                Location = new Point(15, 68),
                Size = new Size(960, 555),
                ReadOnly = true,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells,
                AllowUserToAddRows = false,
                AllowUserToDeleteRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false
            };
            DataGridViewAyarla(dgvHareketler, "hareket");

            hareketPanel.Controls.AddRange(new Control[] { btnGeri, btnYenile, lblBaslik, lblBilgi, dgvHareketler });
            this.Controls.Add(hareketPanel);
        }

        private void HareketListesiniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Hareket_Select", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvHareketler.DataSource = dt;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hareket listesi yüklenemedi: " + ex.Message);
            }
        }

        private void stock_Click(object sender, EventArgs e)
        {
            TakasFormuTemizle();
            TakasIlanlariniYukle();
            TakasListesiniYukle();
            PanelAc(takasPanel);
        }
        private void panel1_Paint(object sender, PaintEventArgs e) { }
    }
}
