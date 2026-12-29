# idx-stock-kmeans-clustering
Clustering 30 Indonesian Stock Exchange (IDX) stocks based on PER, DER, and ROE using K-Means in R.
# IDX Stock K-Means Clustering

Proyek analisis multivariat ini mengelompokkan **30 emiten saham unggulan di Bursa Efek Indonesia (BEI)** berdasarkan tiga rasio keuangan fundamental (**PER**, **DER**, dan **ROE**) periode Oktober 2026 menggunakan metode **Analisis Cluster Non-Hierarki (*K-Means Clustering*)** dengan bahasa pemrograman R.

## 📊 Ringkasan Metodologi
1. **Statistika Deskriptif**: Eksplorasi sebaran data PER, DER, dan ROE.
2. **Uji Asumsi Kelayakan**:
   - Uji Kecukupan Sampel *Kaiser-Meyer-Olkin* (KMO) = **0.52** (> 0.50).
   - Uji Multikolinearitas *Variance Inflation Factor* (VIF) berkisar **1.02 – 1.28** (< 10).
3. **Standardisasi Data**: Transformasi *Z-score* (`scale()`).
4. **Penentuan Klaster Optimal**: Evaluasi metode *Elbow* (WSS) dan *Average Silhouette* menghasilkan **$K = 3$** sebagai pilihan paling optimal dan mudah diinterpretasikan (`Between_SS / Total_SS = 67.7%`).

## 📈 Hasil Klasterisasi (K = 3)
| Klaster | Jumlah Emiten | Karakteristik Utama | Contoh Emiten |
| :--- | :---: | :--- | :--- |
| **Klaster 1** | 19 | Valuasi wajar (PER 7.42x), utang rendah (DER 0.67x), profitabilitas sehat (ROE 14.66%) | BRIS, ANTM, TINS, SIDO, KLBF, ASII |
| **Klaster 2** | 5 | Valuasi pasar sangat tinggi (PER 42.06x), profitabilitas rendah (ROE 1.84%) | TPIA, MDKA, BRPT, GOTO, SMGR |
| **Klaster 3** | 6 | *High leverage* alami sektor perbankan (DER 6.34x), PER murah (6.64x), ROE solid (15.86%) | BBCA, BBRI, BMRI, BBNI, BNGA, NISP |

## 🚀 Cara Melihat Laporan Interaktif
Laporan HTML interaktif (dibuat dengan R Markdown) dapat diakses langsung melalui GitHub Pages di tautan berikut:  
👉 [Lihat Laporan Interaktif](https://azibarzumara.github.io/idx-stock-kmeans-clustering/)

## 🛠️ Library R yang Digunakan
- `psych` (Uji KMO)
- `factoextra` (Visualisasi Elbow, Silhouette, dan Cluster)
- `ggplot2`, `knitr`, `kableExtra` (Laporan R Markdown)
