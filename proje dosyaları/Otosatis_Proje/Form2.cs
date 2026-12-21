using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Windows.Forms;

namespace Otosatis_Proje
{
    public partial class Form2 : Form
    {
        private readonly string _baglantiCumlesi;
        private DataGridView _dgvIlanlar;
        private Button _btnKapat;

        public Form2()
        {
            InitializeComponent();
            _baglantiCumlesi = ConfigurationManager.ConnectionStrings["Oto_SatisConnectionString"].ConnectionString;
            BilesenleriKur();
            this.Load += Form2_Load;
        }

        private void BilesenleriKur()
        {
            this.Text = "Tüm İlanlar - OtoSatış";
            this.Size = new Size(1000, 520);
            this.StartPosition = FormStartPosition.CenterParent;

            _btnKapat = new Button
            {
                Text = "Kapat",
                Size = new Size(90, 28),
                Location = new Point(12, 12)
            };
            _btnKapat.Click += (s, e) => this.Close();

            _dgvIlanlar = new DataGridView
            {
                Location = new Point(12, 48),
                Size = new Size(960, 420),
                Anchor = AnchorStyles.Top | AnchorStyles.Bottom | AnchorStyles.Left | AnchorStyles.Right,
                ReadOnly = true,
                AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.DisplayedCells
            };

            this.Controls.Add(_btnKapat);
            this.Controls.Add(_dgvIlanlar);
        }

        private void Form2_Load(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection baglanti = new SqlConnection(_baglantiCumlesi))
                using (SqlCommand komut = new SqlCommand("dbo.sp_Arac_Satis_Detay_Select", baglanti))
                {
                    komut.CommandType = CommandType.StoredProcedure;
                    SqlDataAdapter da = new SqlDataAdapter(komut);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    _dgvIlanlar.DataSource = dt;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("İlanlar yüklenemedi: " + ex.Message);
            }
        }
    }
}