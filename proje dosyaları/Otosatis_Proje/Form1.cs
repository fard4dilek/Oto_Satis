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
        private TextBox txtModel, txtKm, txtYil, txtFiyat, txtBeygir, txtMotorCc;
        private Button btnKaydet, btnEkleGeri;

        private Panel ilanKaldirPanel;
        private DataGridView dgvKaldirIlanlar;
        private TextBox txtSilSatisId;
        private Label lblSilOnizleme;
        private Button btnIlanKaldir, btnKaldirGeri;

        private Panel ilanGuncellePanel;
        private DataGridView dgvGuncelleIlanlar;
        private ComboBox cmbGuncelleMarka, cmbGuncelleVites, cmbGuncelleYakit, cmbGuncelleKaroseri, cmbGuncelleHasar, cmbGuncelleSube;
        private ComboBox cmbGuncelleMensei, cmbGuncelleTakas, cmbGuncelleKimden, cmbGuncelleRenk, cmbGuncelleCekis, cmbGuncelleDurum;
        private TextBox txtGuncelleModel, txtGuncelleKm, txtGuncelleYil, txtGuncelleFiyat, txtGuncelleBeygir, txtGuncelleMotorCc, txtGuncelleRandevulu;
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
        private DataGridView dgvTakasTeklifleri;
        private ComboBox cmbTakasIstenenArac, cmbTakasTuru, cmbTakasDurumu;
        private TextBox txtTakasMusteriAdSoyad, txtTakasTelefon, txtTakasMusteriArac, txtTakasMusteriYil, txtTakasMusteriKM, txtTakasUsteFiyat, txtTakasAciklama;
        private Label lblTakasSeciliKayit, lblTakasDurumBilgi;
        private Button btnTakasEkle, btnTakasGuncelle, btnTakasSil, btnTakasTemizle, btnTakasGeri;
        private int? _seciliTakasId = null;

        public Form1()
        {
            InitializeComponent();
            _arkaPlanGorseli = ArkaPlanResminiGetir();

            IlanEklePaneliOlustur(); IlanKaldirPaneliOlustur(); IlanGuncellePaneliOlustur();
            RandevuPaneliOlustur(); HasarPaneliOlustur(); TakasPaneliOlustur();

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

        private void OkunabilirlikAyarlariniUygula(Control parent)
        {
            foreach (Control ctrl in parent.Controls)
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
                    dgv.BackgroundColor = Color.FromArgb(241, 245, 249);
                    dgv.ForeColor = Color.FromArgb(15, 23, 42);
                    dgv.DefaultCellStyle.BackColor = Color.White;
                    dgv.DefaultCellStyle.ForeColor = Color.FromArgb(15, 23, 42);
                    dgv.DefaultCellStyle.SelectionBackColor = Color.FromArgb(37, 99, 235);
                    dgv.DefaultCellStyle.SelectionForeColor = Color.White;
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
                using (var cmd = new SqlCommand("dbo.sp_Dashboard_Ozet", baglanti))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    baglanti.Open();
                    using (var rd = cmd.ExecuteReader())
                    {
                        int toplamIlan = 0;
                        if (rd.Read()) toplamIlan = rd["ToplamIlan"] == DBNull.Value ? 0 : Convert.ToInt32(rd["ToplamIlan"]);
                        rd.NextResult();
                        var markaSatirlari = new List<string>();
                        while (rd.Read()) markaSatirlari.Add($"  - {rd["MarkaAdi"]}: {rd["Adet"]} ilan");
                        rd.NextResult();
                        int takasBekleyen = 0;
                        if (rd.Read()) takasBekleyen = rd["BekleyenTakas"] == DBNull.Value ? 0 : Convert.ToInt32(rd["BekleyenTakas"]);
                        rd.NextResult();
                        int agirHasarli = 0;
                        if (rd.Read()) agirHasarli = rd["AgirHasarliArac"] == DBNull.Value ? 0 : Convert.ToInt32(rd["AgirHasarliArac"]);

                        string markaMetni = markaSatirlari.Count > 0 ? string.Join(Environment.NewLine, markaSatirlari) : "  - Kayitli ilan yok.";
                        string mesaj = $"Toplam Ilan: {toplamIlan}\n\nMarka Bazli Ilan:\n{markaMetni}\n\nBekleyen Takas Teklifi: {takasBekleyen}\nAgir Hasarli Arac: {agirHasarli}";
                        MessageBox.Show(mesaj, "Ilan Kontrol Ozeti", MessageBoxButtons.OK, MessageBoxIcon.Information);
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("Ozet bilgiler alinamadi: " + ex.Message); }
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

        private string IlanTakasDurumuGetir(int satisId)
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_GetTakasDurumById", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();
                    var raw = komut.ExecuteScalar()?.ToString()?.Trim() ?? "";
                    if (string.Equals(raw, "Evet", StringComparison.OrdinalIgnoreCase) || raw == "1" || string.Equals(raw, "True", StringComparison.OrdinalIgnoreCase)) return "Evet";
                    return "Hayir";
                }
            }
            catch { }
            return "Hayir";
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
                Size = new Size(776, 132),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };
            dgvTakasTeklifleri.CellClick += dgvTakasTeklifleri_CellClick;

            lblTakasDurumBilgi = new Label
            {
                Text = "İlan Takas Durumu: Seçim bekleniyor...",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 8.5F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(14, 179)
            };

            lblTakasSeciliKayit = new Label
            {
                Text = "Seçili Takas Kaydı: Yok (Güncellemek veya silmek için üstteki listeden satır seç)",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 8.5F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(14, 196)
            };

            int solLblX = 14, solCtlX = 122, sagLblX = 408, sagCtlX = 520, startY = 216, stepY = 25;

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
                        using (var idCmd = new SqlCommand("dbo.sp_Takas_Teklifleri_GetLastId", baglanti))
                        {
                            idCmd.CommandType = CommandType.StoredProcedure;
                            sonTakasId = Convert.ToInt32(idCmd.ExecuteScalar());
                        }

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
            using (var checkCmd = new SqlCommand("dbo.sp_Arac_Hasar_SelectBySatisId", baglanti))
            {
                checkCmd.CommandType = CommandType.StoredProcedure;
                checkCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                using (var dr = checkCmd.ExecuteReader()) { if (dr.Read()) mevcutId = Convert.ToInt32(dr["Hasar_id"]); }
            }

            int hId;
            if (mevcutId.HasValue)
            {
                using (var updCmd = new SqlCommand("dbo.sp_Arac_Hasar_Update", baglanti))
                {
                    updCmd.CommandType = CommandType.StoredProcedure;
                    updCmd.Parameters.Add("@Hasar_id", SqlDbType.Int).Value = mevcutId.Value;
                    updCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    updCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka;
                    updCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model;
                    updCmd.Parameters.Add("@Agir_Hasar_Kaydi", SqlDbType.NVarChar, 20).Value = "Hayir";
                    updCmd.Parameters.Add("@Hasar_Aciklamasi", SqlDbType.NVarChar, 500).Value = "Hatasiz";
                    var p = updCmd.Parameters.Add("@Tramer_Tutari", SqlDbType.Decimal); p.Precision = 12; p.Scale = 0; p.Value = 0m;
                    updCmd.ExecuteNonQuery();
                }
                hId = mevcutId.Value;
            }
            else
            {
                using (var insCmd = new SqlCommand("dbo.sp_Arac_Hasar_Insert", baglanti))
                {
                    insCmd.CommandType = CommandType.StoredProcedure;
                    insCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    insCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka;
                    insCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model;
                    insCmd.Parameters.Add("@Agir_Hasar_Kaydi", SqlDbType.NVarChar, 20).Value = "Hayir";
                    insCmd.Parameters.Add("@Hasar_Aciklamasi", SqlDbType.NVarChar, 500).Value = "Hatasiz";
                    var p = insCmd.Parameters.Add("@Tramer_Tutari", SqlDbType.Decimal); p.Precision = 12; p.Scale = 0; p.Value = 0m;
                    hId = Convert.ToInt32(insCmd.ExecuteScalar());
                }
            }

            using (var updSatis = new SqlCommand("dbo.sp_Arac_Satis_UpdateHasarKaydi", baglanti))
            {
                updSatis.CommandType = CommandType.StoredProcedure;
                updSatis.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                updSatis.Parameters.Add("@Hasar_Kaydi", SqlDbType.Int).Value = hId;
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
                Size = new Size(776, 185),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };
            dgvHasarAraclar.CellClick += dgvHasarAraclar_CellClick;

            lblHasarSeciliArac = new Label
            {
                Text = "Seçili Araç: Yok (Üstteki listeden bir araca tıkla)",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 9F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(15, 234)
            };

            txtHasarMarka = MetinEkle(hasarPanel, "Marka:", 15, 115, 258, "", 90, 215, 21);
            txtHasarModel = MetinEkle(hasarPanel, "Model:", 345, 445, 258, "", 90, 215, 21);

            var lblAgir = new Label { Text = "Ağır Hasar:", ForeColor = Color.White, Location = new Point(15, 288), Size = new Size(90, 20) };

            cmbHasarAgirKaydi = new ComboBox { Location = new Point(115, 285), Size = new Size(120, 21), DropDownStyle = ComboBoxStyle.DropDownList };
            cmbHasarAgirKaydi.Items.AddRange(new object[] { "Hayır", "Evet" });
            cmbHasarAgirKaydi.SelectedIndex = 0;

            txtHasarTramer = MetinEkle(hasarPanel, "Tramer (TL):", 345, 445, 285, "0", 90, 215, 21);
            txtHasarAciklama = MetinEkle(hasarPanel, "Hasar Açıklaması:", 15, 115, 312, "", 95, 545, 22);

            btnEksperKaydet = new Button { Text = "Eksper Sonucu Ekle/Güncelle", Location = new Point(115, 342), Size = new Size(215, 28) };
            btnEksperKaydet.Click += btnEksperKaydet_Click;

            btnHasarSorgula = new Button { Text = "Hasar Sorgula", Location = new Point(345, 342), Size = new Size(215, 28) };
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
            if (!_hasarSeciliSatisId.HasValue) { MessageBox.Show("Once listeden bir arac sec."); return; }
            string marka = txtHasarMarka.Text.Trim(), model = txtHasarModel.Text.Trim();
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();
                    int aracKm = -1;
                    using (var kmCmd = new SqlCommand("dbo.sp_Arac_Satis_SelectById", baglanti))
                    {
                        kmCmd.CommandType = CommandType.StoredProcedure;
                        kmCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        using (var drKm = kmCmd.ExecuteReader()) { if (drKm.Read() && drKm["Arac_Kilometre"] != DBNull.Value) aracKm = Convert.ToInt32(drKm["Arac_Kilometre"]); }
                    }
                    if (aracKm == 0)
                    {
                        _hasarSeciliHasarId = SifirKmHasarKaydiYaz(baglanti, _hasarSeciliSatisId.Value, string.IsNullOrWhiteSpace(marka) ? "Belirtilmedi" : marka, string.IsNullOrWhiteSpace(model) ? "Belirtilmedi" : model);
                        MessageBox.Show("Arac 0 KM oldugu icin hasar kaydi otomatik guncellendi.");
                        HasarListesiniYukle();
                        return;
                    }
                    string agirKaydi = cmbHasarAgirKaydi.SelectedItem?.ToString() ?? "Hayir";
                    string aciklama = txtHasarAciklama.Text.Trim();
                    if (string.IsNullOrWhiteSpace(marka) || string.IsNullOrWhiteSpace(model) || string.IsNullOrWhiteSpace(aciklama)) { MessageBox.Show("Marka, Model ve Hasar Aciklamasi alanlarini doldur."); return; }
                    if (!decimal.TryParse(txtHasarTramer.Text.Trim(), out decimal tramer) || tramer < 0) { MessageBox.Show("Tramer tutarina 0 veya pozitif bir sayi gir."); return; }

                    int? mevcutHasarId = null;
                    using (var checkCmd = new SqlCommand("dbo.sp_Arac_Hasar_SelectBySatisId", baglanti))
                    {
                        checkCmd.CommandType = CommandType.StoredProcedure;
                        checkCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        using (var drH = checkCmd.ExecuteReader()) { if (drH.Read()) mevcutHasarId = Convert.ToInt32(drH["Hasar_id"]); }
                    }
                    int kaydedilenId;
                    if (mevcutHasarId.HasValue)
                    {
                        using (var updCmd = new SqlCommand("dbo.sp_Arac_Hasar_Update", baglanti))
                        {
                            updCmd.CommandType = CommandType.StoredProcedure;
                            updCmd.Parameters.Add("@Hasar_id", SqlDbType.Int).Value = mevcutHasarId.Value;
                            updCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                            updCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka;
                            updCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model;
                            updCmd.Parameters.Add("@Agir_Hasar_Kaydi", SqlDbType.NVarChar, 20).Value = agirKaydi;
                            updCmd.Parameters.Add("@Hasar_Aciklamasi", SqlDbType.NVarChar, 500).Value = aciklama;
                            var pTramer = updCmd.Parameters.Add("@Tramer_Tutari", SqlDbType.Decimal); pTramer.Precision = 12; pTramer.Scale = 0; pTramer.Value = tramer;
                            updCmd.ExecuteNonQuery();
                        }
                        kaydedilenId = mevcutHasarId.Value;
                    }
                    else
                    {
                        using (var insCmd = new SqlCommand("dbo.sp_Arac_Hasar_Insert", baglanti))
                        {
                            insCmd.CommandType = CommandType.StoredProcedure;
                            insCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                            insCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = marka;
                            insCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = model;
                            insCmd.Parameters.Add("@Agir_Hasar_Kaydi", SqlDbType.NVarChar, 20).Value = agirKaydi;
                            insCmd.Parameters.Add("@Hasar_Aciklamasi", SqlDbType.NVarChar, 500).Value = aciklama;
                            var pTramer = insCmd.Parameters.Add("@Tramer_Tutari", SqlDbType.Decimal); pTramer.Precision = 12; pTramer.Scale = 0; pTramer.Value = tramer;
                            kaydedilenId = Convert.ToInt32(insCmd.ExecuteScalar());
                        }
                    }
                    using (var updSatis = new SqlCommand("dbo.sp_Arac_Satis_UpdateHasarKaydi", baglanti))
                    {
                        updSatis.CommandType = CommandType.StoredProcedure;
                        updSatis.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                        updSatis.Parameters.Add("@Hasar_Kaydi", SqlDbType.Int).Value = kaydedilenId;
                        updSatis.ExecuteNonQuery();
                    }
                    _hasarSeciliHasarId = kaydedilenId;
                }
                MessageBox.Show("Eksper sonucu kaydedildi/guncellendi.");
                HasarListesiniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Eksper sonucu kaydedilirken hata olustu: " + ex.Message); }
        }

        private void btnHasarSorgula_Click(object sender, EventArgs e)
        {
            if (!_hasarSeciliSatisId.HasValue) { MessageBox.Show("Once listeden bir arac sec."); return; }
            try
            {
                SifirKmAraclariEsitle();
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Hasar_SelectSorguBySatisId", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _hasarSeciliSatisId.Value;
                    baglanti.Open();
                    using (var dr = komut.ExecuteReader())
                    {
                        if (!dr.Read()) { MessageBox.Show("Secilen arac kaydi bulunamadi."); return; }
                        string marka = dr["Marka"]?.ToString() ?? "";
                        string model = dr["Model"]?.ToString() ?? "";
                        int km = dr["Arac_Kilometre"] != DBNull.Value ? Convert.ToInt32(dr["Arac_Kilometre"]) : -1;
                        bool kayitYok = dr["Hasar_id"] == DBNull.Value;
                        string agir = kayitYok ? "Hayir" : (dr["Agir_Hasar_Kaydi"]?.ToString() ?? "Hayir");
                        string tramer = kayitYok ? "0" : (dr["Tramer_Tutari"]?.ToString() ?? "0");
                        string aciklama = kayitYok ? (km == 0 ? "Hatasiz" : "Eksper kaydi girilmemis") : (dr["Hasar_Aciklamasi"]?.ToString() ?? "");
                        MessageBox.Show($"Arac: {marka} {model}\nAgir Hasar: {agir}\nTramer: {tramer} TL\nAciklama: {aciklama}", "Hasar Sorgu Sonucu");
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("Hasar sorgulanirken hata olustu: " + ex.Message); }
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

            btnKaydet = new Button { Text = "İlanı Kaydet", Location = new Point(sagCtlX, startY + stepY * 9), Size = new Size(190, 28) };
            btnKaydet.Click += btnKaydet_Click;
            ilanEklePanel.Controls.Add(btnKaydet);

            this.Controls.Add(ilanEklePanel);
        }

        private void IlanKaldirPaneliOlustur()
        {
            ilanKaldirPanel = new Panel { Name = "ilanKaldirPanel", Dock = DockStyle.Fill, BackColor = Color.FromArgb(18, 42, 78), Visible = false };

            btnKaldirGeri = new Button { Text = "geri", Size = new Size(75, 23), Location = new Point(12, 12) };
            btnKaldirGeri.Click += btnGeri_Click;

            var lblBaslik = new Label
            {
                Text = "İlan Kaldır",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 13F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(100, 12)
            };

            dgvKaldirIlanlar = new DataGridView
            {
                Location = new Point(12, 42),
                Size = new Size(776, 165),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };
            dgvKaldirIlanlar.CellClick += dgvKaldirIlanlar_CellClick;

            var lblSatisId = new Label { Text = "İlan ID (Satis_id):", ForeColor = Color.White, Location = new Point(165, 222), Size = new Size(125, 20) };
            txtSilSatisId = new TextBox { Location = new Point(295, 219), Size = new Size(125, 23) };

            btnIlanKaldir = new Button { Text = "İlanı Kaldır", Location = new Point(430, 218), Size = new Size(185, 25) };
            btnIlanKaldir.Click += btnIlanKaldir_Click;

            lblSilOnizleme = new Label
            {
                Text = "Yukarıdaki listeden bir ilana tıkla veya İlan ID girip kaldır.",
                ForeColor = Color.White,
                BackColor = Color.FromArgb(25, 65, 120),
                BorderStyle = BorderStyle.FixedSingle,
                Location = new Point(165, 254),
                Size = new Size(450, 68),
                Padding = new Padding(8)
            };

            ilanKaldirPanel.Controls.AddRange(new Control[] {
btnKaldirGeri, lblBaslik, dgvKaldirIlanlar, lblSatisId, txtSilSatisId, btnIlanKaldir, lblSilOnizleme
});

            this.Controls.Add(ilanKaldirPanel);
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
                Size = new Size(776, 115),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };
            dgvGuncelleIlanlar.CellClick += dgvGuncelleIlanlar_CellClick;

            int solLblX = 15, solCtlX = 115, sagLblX = 405, sagCtlX = 505, startY = 165, stepY = 25;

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
                Text = "Seçili İlanı Güncelle",
                Location = new Point(sagCtlX, startY + stepY * 9 - 2),
                Size = new Size(165, 24)
            };
            btnGuncelleKaydet.Click += btnGuncelleKaydet_Click;

            ilanGuncellePanel.Controls.AddRange(new Control[] {
btnGuncelleGeri, lblBaslik, lblSeciliSatisId, dgvGuncelleIlanlar, btnGuncelleKaydet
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
                Text = "Randevulu Araçlar",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 10F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(100, 14)
            };

            dgvRandevuluAraclar = new DataGridView
            {
                Name = "RandevuluAraclar",
                Location = new Point(12, 38),
                Size = new Size(776, 92),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };
            dgvRandevuluAraclar.CellClick += dgvRandevuluAraclar_CellClick;

            var lblRandevusuzBaslik = new Label
            {
                Name = "lblRandevusuzAraclar",
                Text = "Randevusuz Araçlar",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 10F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(12, 134)
            };

            dgvRandevusuzAraclar = new DataGridView
            {
                Name = "RandevusuzAraclar",
                Location = new Point(12, 154),
                Size = new Size(776, 92),
                ReadOnly = true,
                AllowUserToAddRows = false,
                SelectionMode = DataGridViewSelectionMode.FullRowSelect,
                MultiSelect = false,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };
            dgvRandevusuzAraclar.CellClick += dgvRandevusuzAraclar_CellClick;

            lblRandevuSeciliArac = new Label
            {
                Text = "Seçili Araç: Yok",
                ForeColor = Color.White,
                Font = new Font("Microsoft Sans Serif", 9F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(15, 251)
            };

            txtRandevuAdSoyad = MetinEkle(randevuPanel, "İsim Soyisim:", 15, 105, 272, "", 85, 235, 21);
            txtRandevuTelefon = MetinEkle(randevuPanel, "İletişim No:", 355, 435, 272, "", 75, 165, 21);
            txtRandevuNotu = MetinEkle(randevuPanel, "Randevu Notu:", 15, 105, 299, "", 85, 495, 21);

            btnRandevuOlustur = new Button { Text = "Randevu Oluştur", Location = new Point(15, 326), Size = new Size(165, 26) };
            btnRandevuOlustur.Click += btnRandevuOlustur_Click;

            btnRandevuGuncelle = new Button { Text = "Randevu Güncelle", Location = new Point(190, 326), Size = new Size(165, 26) };
            btnRandevuGuncelle.Click += btnRandevuGuncelle_Click;

            btnRandevuSil = new Button { Text = "Randevu Sil", Location = new Point(365, 326), Size = new Size(165, 26) };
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
            using (var cmd = new SqlCommand("dbo.sp_Lookup_Select", baglanti))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@TabloAdi", SqlDbType.NVarChar, 128).Value = tabloAdi;
                var da = new SqlDataAdapter(cmd);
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

                    using (var cmdRandevulu = new SqlCommand("dbo.sp_Arac_Randevu_SelectAll", baglanti))
                    {
                        cmdRandevulu.CommandType = CommandType.StoredProcedure;
                        var daRandevulu = new SqlDataAdapter(cmdRandevulu);
                        var dtRandevulu = new DataTable();
                        daRandevulu.Fill(dtRandevulu);
                        dgvRandevuluAraclar.DataSource = dtRandevulu;
                    }

                    using (var cmdRandevusuz = new SqlCommand("dbo.sp_Arac_Satis_SelectRandevusuz", baglanti))
                    {
                        cmdRandevusuz.CommandType = CommandType.StoredProcedure;
                        var daRandevusuz = new SqlDataAdapter(cmdRandevusuz);
                        var dtRandevusuz = new DataTable();
                        daRandevusuz.Fill(dtRandevusuz);
                        dgvRandevusuzAraclar.DataSource = dtRandevusuz;
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("Randevu listeleri yuklenirken hata olustu: " + ex.Message); }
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

            string marka = r.Cells["Arac_Marka"].Value?.ToString() ?? "";
            string model = r.Cells["Arac_Model"].Value?.ToString() ?? "";
            string adSoyad = r.Cells["Musteri_Ad_Soyad"].Value?.ToString() ?? "";
            string tel = r.Cells["Iletisim_No"].Value?.ToString() ?? "";
            string notu = r.Cells["Randevu_Notu"].Value?.ToString() ?? "";

            txtRandevuAdSoyad.Text = adSoyad; txtRandevuTelefon.Text = tel; txtRandevuNotu.Text = notu;
            lblRandevuSeciliArac.Text = $"Randevulu Kayit -> Satis_id: {_silinecekSatisId} | {marka} {model} | {adSoyad} ({tel})";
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
            if (!_randevuSeciliSatisId.HasValue) { MessageBox.Show("Once randevusuz arac listesinden bir arac sec."); return; }
            string adSoyad = txtRandevuAdSoyad.Text.Trim(), tel = txtRandevuTelefon.Text.Trim(), girilenNot = txtRandevuNotu.Text.Trim();
            if (string.IsNullOrWhiteSpace(adSoyad) || string.IsNullOrWhiteSpace(tel)) { MessageBox.Show("Isim Soyisim ve Iletisim No alanlarini doldur."); return; }
            string randevuNotu = string.IsNullOrWhiteSpace(girilenNot) ? $"{adSoyad} ({tel})" : girilenNot;
            var onay = MessageBox.Show($"#{_randevuSeciliSatisId.Value} icin randevu olusturulsun mu?", "Randevu Onayi", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
            if (onay != DialogResult.Yes) return;
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();
                    int musteriId;
                    using (var cmdM = new SqlCommand("dbo.sp_Musteri_GetOrCreate", baglanti))
                    {
                        cmdM.CommandType = CommandType.StoredProcedure;
                        cmdM.Parameters.Add("@Musteri_Ad_Soyad", SqlDbType.NVarChar, 100).Value = adSoyad;
                        cmdM.Parameters.Add("@Musteri_Telefon", SqlDbType.NVarChar, 20).Value = tel;
                        musteriId = Convert.ToInt32(cmdM.ExecuteScalar());
                    }
                    int? nextRandevuId = null;
                    using (var cmdNext = new SqlCommand("dbo.sp_Randevular_GetNextId", baglanti))
                    {
                        cmdNext.CommandType = CommandType.StoredProcedure;
                        var obj = cmdNext.ExecuteScalar();
                        if (obj != null && obj != DBNull.Value) nextRandevuId = Convert.ToInt32(obj);
                    }
                    using (var insertCmd = new SqlCommand("dbo.sp_Arac_Randevu_Insert", baglanti))
                    {
                        insertCmd.CommandType = CommandType.StoredProcedure;
                        insertCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _randevuSeciliSatisId.Value;
                        insertCmd.Parameters.Add("@Musteri_id", SqlDbType.Int).Value = musteriId;
                        insertCmd.Parameters.Add("@Randevu_id", SqlDbType.Int).Value = (object)nextRandevuId ?? DBNull.Value;
                        insertCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = _randevuSeciliMarka;
                        insertCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = _randevuSeciliModel;
                        insertCmd.Parameters.Add("@Arac_Yil", SqlDbType.Int).Value = _randevuSeciliYil;
                        insertCmd.Parameters.Add("@Iletisim_No", SqlDbType.NVarChar, 50).Value = tel;
                        insertCmd.Parameters.Add("@Randevu_Notu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                        insertCmd.Parameters.Add("@Randevu_Tarihi", SqlDbType.DateTime).Value = DateTime.Now;
                        insertCmd.Parameters.Add("@Musteri_Ad_Soyad", SqlDbType.NVarChar, 200).Value = adSoyad;
                        insertCmd.ExecuteNonQuery();
                    }
                    using (var updateSatis = new SqlCommand("dbo.sp_Arac_Satis_UpdateRandevuDurum", baglanti))
                    {
                        updateSatis.CommandType = CommandType.StoredProcedure;
                        updateSatis.Parameters.Add("@Satis_id", SqlDbType.Int).Value = _randevuSeciliSatisId.Value;
                        updateSatis.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                        updateSatis.ExecuteNonQuery();
                    }
                }
                MessageBox.Show("Randevu olusturuldu.");
                txtRandevuAdSoyad.Clear(); txtRandevuTelefon.Clear(); txtRandevuNotu.Clear();
                _randevuSeciliSatisId = null; lblRandevuSeciliArac.Text = "Secili Arac: Yok";
                RandevuListeleriniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Randevu olusturulurken hata olustu: " + ex.Message); }
        }

        private void btnRandevuGuncelle_Click(object sender, EventArgs e)
        {
            if (!_guncellenecekRandevuId.HasValue && !_guncellenecekSatisId.HasValue) { MessageBox.Show("Once randevulu arac listesinden bir kayit sec."); return; }
            string adSoyad = txtRandevuAdSoyad.Text.Trim(), tel = txtRandevuTelefon.Text.Trim(), girilenNot = txtRandevuNotu.Text.Trim();
            if (string.IsNullOrWhiteSpace(adSoyad) || string.IsNullOrWhiteSpace(tel)) { MessageBox.Show("Isim Soyisim ve Iletisim No alanlarini doldur."); return; }
            string randevuNotu = string.IsNullOrWhiteSpace(girilenNot) ? $"{adSoyad} ({tel})" : girilenNot;
            var onay = MessageBox.Show("Secili randevu guncellensin mi?", "Randevu Guncelleme Onayi", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
            if (onay != DialogResult.Yes) return;
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();
                    int? hedefSatisId = _guncellenecekSatisId; int? hedefRandevuId = _guncellenecekRandevuId; int? musteriId = null; DateTime tarih = DateTime.Now;
                    string marka = _randevuSeciliMarka, model = _randevuSeciliModel; int yil = _randevuSeciliYil; int? randevuRefId = null;
                    if (hedefRandevuId.HasValue)
                    {
                        using (var getCmd = new SqlCommand("dbo.sp_Arac_Randevu_SelectById", baglanti)) { getCmd.CommandType = CommandType.StoredProcedure; getCmd.Parameters.Add("@Arac_Randevu_id", SqlDbType.Int).Value = hedefRandevuId.Value; using (var dr = getCmd.ExecuteReader()) { if (dr.Read()) { hedefSatisId = Convert.ToInt32(dr["Satis_id"]); musteriId = dr["Musteri_id"] == DBNull.Value ? (int?)null : Convert.ToInt32(dr["Musteri_id"]); randevuRefId = dr["Randevu_id"] == DBNull.Value ? (int?)null : Convert.ToInt32(dr["Randevu_id"]); marka = dr["Arac_Marka"]?.ToString() ?? marka; model = dr["Arac_Model"]?.ToString() ?? model; yil = dr["Arac_Yil"] == DBNull.Value ? yil : Convert.ToInt32(dr["Arac_Yil"]); if (dr["Randevu_Tarihi"] != DBNull.Value) tarih = Convert.ToDateTime(dr["Randevu_Tarihi"]); } } }
                    }
                    else if (hedefSatisId.HasValue)
                    {
                        using (var getCmd = new SqlCommand("dbo.sp_Arac_Randevu_SelectBySatisId", baglanti)) { getCmd.CommandType = CommandType.StoredProcedure; getCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value; using (var dr = getCmd.ExecuteReader()) { if (dr.Read()) { hedefRandevuId = Convert.ToInt32(dr["Arac_Randevu_id"]); musteriId = dr["Musteri_id"] == DBNull.Value ? (int?)null : Convert.ToInt32(dr["Musteri_id"]); randevuRefId = dr["Randevu_id"] == DBNull.Value ? (int?)null : Convert.ToInt32(dr["Randevu_id"]); marka = dr["Arac_Marka"]?.ToString() ?? marka; model = dr["Arac_Model"]?.ToString() ?? model; yil = dr["Arac_Yil"] == DBNull.Value ? yil : Convert.ToInt32(dr["Arac_Yil"]); if (dr["Randevu_Tarihi"] != DBNull.Value) tarih = Convert.ToDateTime(dr["Randevu_Tarihi"]); } } }
                    }
                    if (!hedefRandevuId.HasValue || !hedefSatisId.HasValue || !musteriId.HasValue) { MessageBox.Show("Randevu kaydi bulunamadi."); return; }
                    using (var updRandevuCmd = new SqlCommand("dbo.sp_Arac_Randevu_Update", baglanti))
                    {
                        updRandevuCmd.CommandType = CommandType.StoredProcedure;
                        updRandevuCmd.Parameters.Add("@Arac_Randevu_id", SqlDbType.Int).Value = hedefRandevuId.Value;
                        updRandevuCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value;
                        updRandevuCmd.Parameters.Add("@Musteri_id", SqlDbType.Int).Value = musteriId.Value;
                        updRandevuCmd.Parameters.Add("@Randevu_id", SqlDbType.Int).Value = (object)randevuRefId ?? DBNull.Value;
                        updRandevuCmd.Parameters.Add("@Arac_Marka", SqlDbType.NVarChar, 100).Value = (object)marka ?? DBNull.Value;
                        updRandevuCmd.Parameters.Add("@Arac_Model", SqlDbType.NVarChar, 100).Value = (object)model ?? DBNull.Value;
                        updRandevuCmd.Parameters.Add("@Arac_Yil", SqlDbType.Int).Value = yil;
                        updRandevuCmd.Parameters.Add("@Iletisim_No", SqlDbType.NVarChar, 50).Value = tel;
                        updRandevuCmd.Parameters.Add("@Randevu_Notu", SqlDbType.NVarChar, 400).Value = randevuNotu;
                        updRandevuCmd.Parameters.Add("@Randevu_Tarihi", SqlDbType.DateTime).Value = tarih;
                        updRandevuCmd.Parameters.Add("@Musteri_Ad_Soyad", SqlDbType.NVarChar, 200).Value = adSoyad;
                        updRandevuCmd.ExecuteNonQuery();
                    }
                    using (var updSatisCmd = new SqlCommand("dbo.sp_Arac_Satis_UpdateRandevuDurum", baglanti)) { updSatisCmd.CommandType = CommandType.StoredProcedure; updSatisCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value; updSatisCmd.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = randevuNotu; updSatisCmd.ExecuteNonQuery(); }
                }
                MessageBox.Show("Randevu guncellendi.");
                txtRandevuAdSoyad.Clear(); txtRandevuTelefon.Clear(); txtRandevuNotu.Clear();
                _guncellenecekRandevuId = null; _guncellenecekSatisId = null; _silinecekRandevuId = null; _silinecekSatisId = null;
                lblRandevuSeciliArac.Text = "Secili Arac: Yok"; RandevuListeleriniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Randevu guncellenirken hata olustu: " + ex.Message); }
        }

                private void btnRandevuSil_Click(object sender, EventArgs e)
        {
            if (!_silinecekSatisId.HasValue && !_silinecekRandevuId.HasValue) { MessageBox.Show("Once randevulu arac listesinden silinecek kaydi sec."); return; }
            var onay = MessageBox.Show("Secili randevu silinsin mi?", "Randevu Silme Onayi", MessageBoxButtons.YesNo, MessageBoxIcon.Warning);
            if (onay != DialogResult.Yes) return;
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();
                    int? hedefSatisId = _silinecekSatisId;
                    if (!hedefSatisId.HasValue && _silinecekRandevuId.HasValue)
                    {
                        using (var getSatisCmd = new SqlCommand("dbo.sp_Arac_Randevu_GetSatisIdById", baglanti)) { getSatisCmd.CommandType = CommandType.StoredProcedure; getSatisCmd.Parameters.Add("@Arac_Randevu_id", SqlDbType.Int).Value = _silinecekRandevuId.Value; var res = getSatisCmd.ExecuteScalar(); if (res != null && res != DBNull.Value) hedefSatisId = Convert.ToInt32(res); }
                    }
                    if (_silinecekRandevuId.HasValue)
                    {
                        using (var delCmd = new SqlCommand("dbo.sp_Arac_Randevu_Delete", baglanti)) { delCmd.CommandType = CommandType.StoredProcedure; delCmd.Parameters.Add("@Arac_Randevu_id", SqlDbType.Int).Value = _silinecekRandevuId.Value; delCmd.ExecuteNonQuery(); }
                    }
                    else if (hedefSatisId.HasValue)
                    {
                        using (var delCmd = new SqlCommand("dbo.sp_Arac_Randevu_DeleteBySatisId", baglanti)) { delCmd.CommandType = CommandType.StoredProcedure; delCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value; delCmd.ExecuteNonQuery(); }
                    }
                    if (hedefSatisId.HasValue)
                    {
                        using (var updCmd = new SqlCommand("dbo.sp_Arac_Satis_UpdateRandevuDurum", baglanti)) { updCmd.CommandType = CommandType.StoredProcedure; updCmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = hedefSatisId.Value; updCmd.Parameters.Add("@Randevulu", SqlDbType.NVarChar, 400).Value = "Randevu Yok"; updCmd.ExecuteNonQuery(); }
                    }
                }
                MessageBox.Show("Randevu silindi.");
                txtRandevuAdSoyad.Clear(); txtRandevuTelefon.Clear(); txtRandevuNotu.Clear();
                _silinecekRandevuId = null; _silinecekSatisId = null; _guncellenecekRandevuId = null; _guncellenecekSatisId = null;
                lblRandevuSeciliArac.Text = "Secili Arac: Yok"; RandevuListeleriniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Randevu silinirken hata olustu: " + ex.Message); }
        }

private void KaldirListesiniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_SelectDetay", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvKaldirIlanlar.DataSource = dt;
                }
            }
            catch (Exception ex) { MessageBox.Show("İlan listesi yüklenemedi: " + ex.Message); }
        }

        private void dgvKaldirIlanlar_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;

            var idVal = dgvKaldirIlanlar.Rows[e.RowIndex].Cells["Satis_id"].Value;
            if (idVal == null || idVal == DBNull.Value) return;

            txtSilSatisId.Text = idVal.ToString();
            SilOnizlemeGetir(Convert.ToInt32(idVal));
        }

        private void GuncelleListesiniYukle()
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_SelectDetay", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    var da = new SqlDataAdapter(komut);
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvGuncelleIlanlar.DataSource = dt;
                }
            }
            catch (Exception ex) { MessageBox.Show("İlan listesi yüklenemedi: " + ex.Message); }
        }

        private void dgvGuncelleIlanlar_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) return;

            var idVal = dgvGuncelleIlanlar.Rows[e.RowIndex].Cells["Satis_id"].Value;
            if (idVal == null || idVal == DBNull.Value) return;

            IlanDetayiniFormaDoldur(Convert.ToInt32(idVal));
        }

                private void IlanDetayiniFormaDoldur(int satisId)
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_SelectById", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();

                    using (var dr = komut.ExecuteReader())
                    {
                        if (!dr.Read()) { MessageBox.Show("Secilen ilan bulunamadi."); return; }

                        _seciliSatisId = satisId;
                        lblSeciliSatisId.Text = $"Secili ilan ID: {satisId}";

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
            }
            catch (Exception ex) { MessageBox.Show("Ilan detaylari cekilirken hata olustu: " + ex.Message); }
        }

private void btnGuncelleKaydet_Click(object sender, EventArgs e)
        {
            if (!_seciliSatisId.HasValue) { MessageBox.Show("Önce yukarıdaki listeden güncellemek istediğin ilana tıkla."); return; }

            if (string.IsNullOrWhiteSpace(txtGuncelleModel.Text) || string.IsNullOrWhiteSpace(txtGuncelleRandevulu.Text))
            { MessageBox.Show("Model ve Randevu alanları boş bırakılamaz."); return; }

            if (cmbGuncelleMarka.SelectedValue == null || cmbGuncelleVites.SelectedValue == null || cmbGuncelleYakit.SelectedValue == null ||
            cmbGuncelleKaroseri.SelectedValue == null || cmbGuncelleHasar.SelectedValue == null || cmbGuncelleSube.SelectedValue == null ||
            cmbGuncelleMensei.SelectedValue == null || cmbGuncelleTakas.SelectedValue == null || cmbGuncelleKimden.SelectedValue == null ||
            cmbGuncelleRenk.SelectedValue == null || cmbGuncelleCekis.SelectedValue == null || cmbGuncelleDurum.SelectedValue == null)
            { MessageBox.Show("Tüm seçim kutularından değer seçildiğinden emin ol."); return; }

            if (!int.TryParse(txtGuncelleKm.Text.Trim(), out int km) ||
            !int.TryParse(txtGuncelleYil.Text.Trim(), out int yil) ||
            !int.TryParse(txtGuncelleBeygir.Text.Trim(), out int beygir) ||
            !int.TryParse(txtGuncelleMotorCc.Text.Trim(), out int motorCc) ||
            !decimal.TryParse(txtGuncelleFiyat.Text.Trim(), out decimal fiyat))
            { MessageBox.Show("Yıl, KM, Beygir, Motor CC ve Fiyat alanlarına geçerli sayı gir."); return; }

            if (!SayisalAlanlarGecerliMi(km, yil, beygir, motorCc, fiyat)) return;

            var onay = MessageBox.Show(
            $"{_seciliSatisId.Value} numaralı ilanı güncellemek istediğinizden emin misiniz?",
            "Güncelleme Onayı",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Question);

            if (onay != DialogResult.Yes) return;

            string sql = @"
UPDATE dbo.Arac_Satis SET
Arac_Marka = @Arac_Marka,
Arac_Model = @Arac_Model,
Arac_Vites = @Arac_Vites,
Arac_Yakit = @Arac_Yakit,
Arac_Karoseri = @Arac_Karoseri,
Hasar_Kaydi = @Hasar_Kaydi,
Arac_konumu = @Arac_konumu,
Arac_Mensei = @Arac_Mensei,
Arac_Kilometre = @Arac_Kilometre,
Arac_Yil = @Arac_Yil,
Arac_Takas = @Arac_Takas,
Arac_Kimden = @Arac_Kimden,
Arac_Renk = @Arac_Renk,
Arac_Cekis = @Arac_Cekis,
Arac_Durum = @Arac_Durum,
Arac_Fiyat = @Arac_Fiyat,
Arac_Beygir = @Arac_Beygir,
Arac_Motor_Hacim_Cc = @Arac_Motor_Hacim_Cc,
Randevulu = @Randevulu
WHERE Satis_id = @Satis_id";

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand(sql, baglanti))
                {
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

                    baglanti.Open();
                    komut.ExecuteNonQuery();

                    if (km == 0) SifirKmHasarKaydiYaz(baglanti, _seciliSatisId.Value, cmbGuncelleMarka.Text, txtGuncelleModel.Text.Trim());
                }

                MessageBox.Show("İlan başarıyla güncellendi.");
                GuncelleListesiniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Güncelleme hatası: " + ex.Message); }
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            GorselVeYerlesimAyarlariniUygula();
            ilanpanel.Visible = false; ilanEklePanel.Visible = false; ilanKaldirPanel.Visible = false;
            ilanGuncellePanel.Visible = false; randevuPanel.Visible = false; hasarPanel.Visible = false;
            if (takasPanel != null) takasPanel.Visible = false;
            mainpanel.Visible = true; mainpanel.BringToFront();
            _p = mainpanel;
            PanelIceriginiOrtala(mainpanel);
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
        private void sales_Click(object sender, EventArgs e) { PanelAc(ilanpanel); }
        private void btnGeri_Click(object sender, EventArgs e) { GeriDon(); }
        private void btnIleri_Click(object sender, EventArgs e) { IleriGit(); }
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

        private void add_Click(object sender, EventArgs e)
        {
            SecenekleriYukle(
            cmbMarka, cmbVites, cmbYakit, cmbKaroseri, cmbHasar, cmbSube,
            cmbMensei, cmbTakas, cmbKimden, cmbRenk, cmbCekis, cmbDurum);
            PanelAc(ilanEklePanel);
        }

        private void delete_Click(object sender, EventArgs e)
        {
            txtSilSatisId.Clear();
            lblSilOnizleme.Text = "Yukarıdaki listeden bir ilana tıkla veya İlan ID girip kaldır.";
            KaldirListesiniYukle();
            PanelAc(ilanKaldirPanel);
        }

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

        private void check_Click(object sender, EventArgs e) { IlanKontrolOzetiGoster(); }

        private void stock_Click(object sender, EventArgs e)
        {
            TakasFormuTemizle();
            TakasIlanlariniYukle();
            TakasListesiniYukle();
            PanelAc(takasPanel);
        }

                private void SilOnizlemeGetir(int satisId)
        {
            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand("dbo.sp_Arac_Satis_SelectDetayById", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    komut.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                    baglanti.Open();
                    using (var dr = komut.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblSilOnizleme.Text = $"ID: {satisId} | {dr["Marka"]} {dr["Model"]} ({dr["Yil"]})\nKM: {dr["Kilometre"]} | Fiyat: {dr["Fiyat"]}";
                        }
                        else lblSilOnizleme.Text = $"Satis_id = {satisId} olan ilan bulunamadi.";
                    }
                }
            }
            catch (Exception ex) { MessageBox.Show("Ilan bilgisi getirilemedi: " + ex.Message); }
        }

private void BagliKayitlariVeIlaniSil(SqlConnection baglanti, int satisId)
        {
            using (var cmd = new SqlCommand("dbo.sp_Arac_Satis_DeleteCascade", baglanti))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                cmd.ExecuteNonQuery();
            }
        }

        private void btnIlanKaldir_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtSilSatisId.Text.Trim(), out int satisId) || satisId <= 0)
            { MessageBox.Show("Gecerli bir Ilan ID gir."); return; }

            var onay = MessageBox.Show(
            $"{satisId} numarali ilani kalici olarak kaldirmak istedigine emin misin?",
            "Ilan Kaldirma Onayi",
            MessageBoxButtons.YesNo,
            MessageBoxIcon.Warning);

            if (onay != DialogResult.Yes) return;

            try
            {
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                {
                    baglanti.Open();
                    using (var cmd = new SqlCommand("dbo.sp_Arac_Satis_DeleteCascade", baglanti))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Satis_id", SqlDbType.Int).Value = satisId;
                        cmd.ExecuteNonQuery();
                    }
                }

                MessageBox.Show("Ilan ve bagli kayitlar kaldirildi.");
                txtSilSatisId.Clear();
                lblSilOnizleme.Text = "Yukaridaki listeden bir ilana tikla veya Ilan ID girip kaldir.";
                KaldirListesiniYukle();
            }
            catch (Exception ex) { MessageBox.Show("Silme hatasi: " + ex.Message); }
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

            string sql = @"
INSERT INTO Arac_Satis
(Arac_Marka, Arac_Model, Arac_Vites, Arac_Yakit, Arac_Karoseri, Hasar_Kaydi,
Arac_konumu, Arac_Mensei, Arac_Kilometre, Arac_Yil, Arac_Takas, Arac_Kimden,
Arac_Renk, Arac_Cekis, Arac_Durum, Arac_Fiyat, Arac_Beygir, Arac_Motor_Hacim_Cc, Randevulu)
VALUES
(@Arac_Marka, @Arac_Model, @Arac_Vites, @Arac_Yakit, @Arac_Karoseri, @Hasar_Kaydi,
@Arac_konumu, @Arac_Mensei, @Arac_Kilometre, @Arac_Yil, @Arac_Takas, @Arac_Kimden,
@Arac_Renk, @Arac_Cekis, @Arac_Durum, @Arac_Fiyat, @Arac_Beygir, @Arac_Motor_Hacim_Cc, @Randevulu);
SELECT CAST(SCOPE_IDENTITY() AS INT);";

            try
            {
                int yeniId;
                using (var baglanti = new SqlConnection(_baglantiCumlesi))
                using (var komut = new SqlCommand(sql, baglanti))
                {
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

                    baglanti.Open();
                    yeniId = Convert.ToInt32(komut.ExecuteScalar());

                    if (km == 0) SifirKmHasarKaydiYaz(baglanti, yeniId, cmbMarka.Text, txtModel.Text.Trim());
                }

                MessageBox.Show(km == 0
                ? "0 KM ilan eklendi ve hasar kaydı otomatik 'Hatasız / Hayır / 0 TL' olarak işlendi."
                : "İlan başarıyla eklendi (Durum: Randevu Yok).");
                txtModel.Clear();
                GeriDon();
            }
            catch (Exception ex) { MessageBox.Show("Kayıt hatası: " + ex.Message); }
        }

        private void all_Click(object sender, EventArgs e) { using (var frm = new Form2()) { frm.ShowDialog(this); } }

        private void panel1_Paint(object sender, PaintEventArgs e) { }
    }
}