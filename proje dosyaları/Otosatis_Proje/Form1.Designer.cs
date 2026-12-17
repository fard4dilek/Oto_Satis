using System.Drawing;
using System.Windows.Forms;

namespace Otosatis_Proje
{
    partial class Form1
    {
        private System.ComponentModel.IContainer components = null;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.ilanpanel = new System.Windows.Forms.Panel();
            this.all = new System.Windows.Forms.Button();
            this.geri = new System.Windows.Forms.Button();
            this.add = new System.Windows.Forms.Button();
            this.check = new System.Windows.Forms.Button();
            this.update = new System.Windows.Forms.Button();
            this.delete = new System.Windows.Forms.Button();
            this.mainpanel = new System.Windows.Forms.Panel();
            this.textBox1 = new System.Windows.Forms.TextBox();
            this.groupBox1 = new System.Windows.Forms.GroupBox();
            this.tramer = new System.Windows.Forms.Button();
            this.stock = new System.Windows.Forms.Button();
            this.date = new System.Windows.Forms.Button();
            this.sales = new System.Windows.Forms.Button();
            this.hareket = new System.Windows.Forms.Button();
            this.rapor = new System.Windows.Forms.Button();
            this.ilanpanel.SuspendLayout();
            this.mainpanel.SuspendLayout();
            this.groupBox1.SuspendLayout();
            this.SuspendLayout();
            // 
            // ilanpanel
            // 
            this.ilanpanel.Controls.Add(this.all);
            this.ilanpanel.Controls.Add(this.geri);
            this.ilanpanel.Controls.Add(this.add);
            this.ilanpanel.Controls.Add(this.check);
            this.ilanpanel.Controls.Add(this.update);
            this.ilanpanel.Controls.Add(this.delete);
            this.ilanpanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.ilanpanel.Location = new System.Drawing.Point(0, 0);
            this.ilanpanel.Name = "ilanpanel";
            this.ilanpanel.Size = new System.Drawing.Size(800, 450);
            this.ilanpanel.TabIndex = 4;
            // 
            // all
            // 
            this.all.Location = new System.Drawing.Point(277, 304);
            this.all.Name = "all";
            this.all.Size = new System.Drawing.Size(239, 23);
            this.all.TabIndex = 5;
            this.all.Text = "Tüm İlanları Görüntüle";
            this.all.UseVisualStyleBackColor = true;
            this.all.Click += new System.EventHandler(this.all_Click);
            // 
            // geri
            // 
            this.geri.ForeColor = System.Drawing.SystemColors.ControlText;
            this.geri.Location = new System.Drawing.Point(3, 3);
            this.geri.Name = "geri";
            this.geri.Size = new System.Drawing.Size(75, 23);
            this.geri.TabIndex = 4;
            this.geri.Text = "geri";
            this.geri.UseVisualStyleBackColor = true;
            this.geri.Click += new System.EventHandler(this.btnGeri_Click);
            // 
            // add
            // 
            this.add.Location = new System.Drawing.Point(277, 108);
            this.add.Name = "add";
            this.add.Size = new System.Drawing.Size(239, 23);
            this.add.TabIndex = 0;
            this.add.Text = "İlan Ekle";
            this.add.UseVisualStyleBackColor = true;
            this.add.Click += new System.EventHandler(this.add_Click);
            // 
            // check
            // 
            this.check.Location = new System.Drawing.Point(277, 258);
            this.check.Name = "check";
            this.check.Size = new System.Drawing.Size(239, 23);
            this.check.TabIndex = 3;
            this.check.Text = "İlanları Kontrol Et";
            this.check.UseVisualStyleBackColor = true;
            this.check.Click += new System.EventHandler(this.check_Click);
            // 
            // update
            // 
            this.update.Location = new System.Drawing.Point(277, 212);
            this.update.Name = "update";
            this.update.Size = new System.Drawing.Size(239, 23);
            this.update.TabIndex = 2;
            this.update.Text = "Mevcut İlanı Güncelle";
            this.update.UseVisualStyleBackColor = true;
            this.update.Click += new System.EventHandler(this.update_Click);
            // 
            // delete
            // 
            this.delete.Location = new System.Drawing.Point(277, 166);
            this.delete.Name = "delete";
            this.delete.Size = new System.Drawing.Size(239, 23);
            this.delete.TabIndex = 1;
            this.delete.Text = "İlan Kaldır";
            this.delete.UseVisualStyleBackColor = true;
            this.delete.Click += new System.EventHandler(this.delete_Click);
            // 
            // mainpanel
            // 
            this.mainpanel.Controls.Add(this.textBox1);
            this.mainpanel.Controls.Add(this.groupBox1);
            this.mainpanel.Dock = System.Windows.Forms.DockStyle.Fill;
            this.mainpanel.Location = new System.Drawing.Point(0, 0);
            this.mainpanel.Name = "mainpanel";
            this.mainpanel.Size = new System.Drawing.Size(800, 450);
            this.mainpanel.TabIndex = 0;
            // 
            // textBox1
            // 
            this.textBox1.BackColor = System.Drawing.SystemColors.Highlight;
            this.textBox1.Font = new System.Drawing.Font("Microsoft Sans Serif", 15.75F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(162)));
            this.textBox1.ForeColor = System.Drawing.SystemColors.HighlightText;
            this.textBox1.Location = new System.Drawing.Point(277, 13);
            this.textBox1.Name = "textBox1";
            this.textBox1.ReadOnly = true;
            this.textBox1.Size = new System.Drawing.Size(248, 31);
            this.textBox1.TabIndex = 3;
            this.textBox1.Text = "Otosatış\'a Hoşgeldiniz";
            // 
            // groupBox1
            // 
            this.groupBox1.Controls.Add(this.tramer);
            this.groupBox1.Controls.Add(this.stock);
            this.groupBox1.Controls.Add(this.date);
            this.groupBox1.Controls.Add(this.rapor);
            this.groupBox1.Controls.Add(this.hareket);
            this.groupBox1.Controls.Add(this.sales);
            this.groupBox1.Location = new System.Drawing.Point(188, 99);
            this.groupBox1.Name = "groupBox1";
            this.groupBox1.Size = new System.Drawing.Size(429, 315);
            this.groupBox1.TabIndex = 2;
            this.groupBox1.TabStop = false;
            // 
            // tramer
            // 
            this.tramer.Location = new System.Drawing.Point(121, 199);
            this.tramer.Name = "tramer";
            this.tramer.Size = new System.Drawing.Size(185, 23);
            this.tramer.TabIndex = 3;
            this.tramer.Text = "Hasar Kaydı Sorgulama";
            this.tramer.UseVisualStyleBackColor = true;
            this.tramer.Click += new System.EventHandler(this.tramer_Click);
            // 
            // stock
            // 
            this.stock.Location = new System.Drawing.Point(121, 170);
            this.stock.Name = "stock";
            this.stock.Size = new System.Drawing.Size(185, 23);
            this.stock.TabIndex = 2;
            this.stock.Text = "Takas Teklifleri";
            this.stock.UseVisualStyleBackColor = true;
            this.stock.Click += new System.EventHandler(this.stock_Click);
            // 
            // date
            // 
            this.date.Location = new System.Drawing.Point(121, 141);
            this.date.Name = "date";
            this.date.Size = new System.Drawing.Size(185, 23);
            this.date.TabIndex = 1;
            this.date.Text = "Randevu İşlemleri";
            this.date.UseVisualStyleBackColor = true;
            this.date.Click += new System.EventHandler(this.randevu_Click);
                        // 
            // sales
            // 
            this.sales.Location = new System.Drawing.Point(121, 112);
            this.sales.Name = "sales";
            this.sales.Size = new System.Drawing.Size(185, 23);
            this.sales.TabIndex = 0;
            this.sales.Text = "İlan İşlemleri";
            this.sales.UseVisualStyleBackColor = true;
            this.sales.Click += new System.EventHandler(this.sales_Click_1);
            // 
            // hareket
            // 
            this.hareket.Location = new System.Drawing.Point(121, 228);
            this.hareket.Name = "hareket";
            this.hareket.Size = new System.Drawing.Size(185, 23);
            this.hareket.TabIndex = 4;
            this.hareket.Text = "Satış / Takas / Alım Hareketleri";
            this.hareket.UseVisualStyleBackColor = true;
            this.hareket.Click += new System.EventHandler(this.hareket_Click);
            // 
            // rapor
            // 
            this.rapor.Location = new System.Drawing.Point(121, 257);
            this.rapor.Name = "rapor";
            this.rapor.Size = new System.Drawing.Size(185, 23);
            this.rapor.TabIndex = 5;
            this.rapor.Text = "Raporlar";
            this.rapor.UseVisualStyleBackColor = true;
            this.rapor.Click += new System.EventHandler(this.rapor_Click);
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.BackColor = System.Drawing.SystemColors.Highlight;
            this.ClientSize = new System.Drawing.Size(800, 450);
            this.Controls.Add(this.mainpanel);
            this.Controls.Add(this.ilanpanel);
            this.Name = "Form1";
            this.Text = "OtoSatış";
            this.ilanpanel.ResumeLayout(false);
            this.mainpanel.ResumeLayout(false);
            this.mainpanel.PerformLayout();
            this.groupBox1.ResumeLayout(false);
            this.ResumeLayout(false);

        }

        private Panel mainpanel;
        private TextBox textBox1;
        private GroupBox groupBox1;
        private Button tramer;
        private Button stock;
        private Button date;
        private Button sales;
        private Button hareket;
        private Button rapor;
        private Panel ilanpanel;
        private Button check;
        private Button update;
        private Button delete;
        private Button add;
        private Button geri;
        private Button all;
    }
}