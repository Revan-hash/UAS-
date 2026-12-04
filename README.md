 UAS — Sistem Basis Data 

Nama Mahasiswa: Muhammad Revan Adrian Hadinata

NIM / Student Number: 1251420109

Kelas: D

Tanggal Lahir: 27-07-2007

Dosen Pengampu: Rizal Broer (rizalbroer@uinjkt.ac.id)

Struktur Repository

01_ddl_adjusted_wf_hr.sql — Script DDL yang telah disesuaikan khusus untuk skema World Factbook (WF_*) dan tabel DEPARTMENTS (HR).

02_uas_sql_solutions.sql — Kumpulan query SQL untuk menjawab Soal No. 1 hingga No. 18.

screenshots/ — Folder berisi bukti tangkapan layar (print screen) eksekusi DDL dan hasil output seluruh query pada Oracle APEX - SQL Lab.

Laporan_UAS_Oracle_SQL.pdf — Dokumen laporan lengkap berisi analisis DDL, skema relasi tabel, logika berpikir tiap soal, dan bukti eksekusi.

Ringkasan Analisis & Penyesuaian Script DDL (Bonus)

File SQL_Schema.sql awal memuat 4 skema terpisah (WF_*, F_*, D_*, dan HR). Untuk keperluan ujian ini:

Pemilihan Skema: Hanya skema WF_* (WF_COUNTRIES, WF_WORLD_REGIONS, WF_CURRENCIES, WF_LANGUAGES, WF_SPOKEN_LANGUAGES) untuk Soal 1 & 3–18 serta tabel DEPARTMENTS (beserta tabel induknya REGIONS, COUNTRIES, LOCATIONS) untuk Soal 2 yang dijalankan. Skema restoran (F_*) dan acara (D_*) dieliminasi agar workspace APEX tetap bersih.

Urutan Eksekusi & Integritas Referensial: Perintah DROP TABLE disusun dari tabel anak ke tabel induk, sedangkan CREATE TABLE dan INSERT disusun dari tabel induk ke tabel anak agar tidak melanggar aturan Foreign Key.

Optimasi & Validasi: Penggunaan indeks pada kolom Foreign Key (WF_CTRY_REG_IDX, WF_CTRY_CURR_IDX) mempercepat operasi JOIN antar tabel.
