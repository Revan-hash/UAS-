-- ============================================================================
-- KUMPULAN QUERY JAWABAN UAS ORACLE SQL (SOAL 1 - 18)
-- Data Kelahiran Mahasiswa: 27-07-2007 (Bulan: Juli / Jul)
-- ============================================================================

-- SOAL 1 [Bobot 2.5]
-- Menampilkan country_name dan region_id dari semua data di wf_countries
SELECT country_name, region_id
FROM wf_countries;

-- SOAL 2 [Bobot 2.5]
-- Menampilkan department_id dan department_name diurutkan berdasarkan department_id
SELECT department_id, department_name
FROM departments
ORDER BY department_id ASC;

-- SOAL 3 [Bobot 5]
-- Menampilkan country_name, capitol, dan area khusus region 9, urut country_name
SELECT country_name, capitol, area
FROM wf_countries
WHERE region_id = 9
ORDER BY country_name ASC;

-- SOAL 4 [Bobot 2.5]
-- Menampilkan semua negara yang diawali huruf 'S'
SELECT country_name
FROM wf_countries
WHERE country_name LIKE 'S%';

-- SOAL 5 [Bobot 2.5]
-- Menampilkan negara berawalan 'S' beserta mata uang yang digunakan
SELECT c.country_name, c.currency_code, cur.currency_name
FROM wf_countries c
JOIN wf_currencies cur ON c.currency_code = cur.currency_code
WHERE c.country_name LIKE 'S%';

-- SOAL 6 [Bobot 5]
-- Negara dengan highest_elevation antara 5000 dan 6000, urut tertinggi ke terendah
SELECT country_name, highest_elevation
FROM wf_countries
WHERE highest_elevation BETWEEN 5000 AND 6000
ORDER BY highest_elevation DESC;

-- SOAL 7 [Bobot 5]
-- Daftar region_id unik di tabel wf_countries
SELECT DISTINCT region_id
FROM wf_countries
ORDER BY region_id;

-- SOAL 8 [Bobot 5]
-- Negara merdeka tahun 1944-1946 beserta ibukota, dikelompokkan dalam region_id & region_name
SELECT r.region_id, r.region_name, c.country_name, c.capitol, c.date_of_independence
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id
WHERE REGEXP_LIKE(c.date_of_independence, '194[4-6]$')
ORDER BY r.region_id, c.country_name;

-- SOAL 9 [Bobot 10]
-- Daftar & TOTAL jumlah negara merdeka sebelum Indonesia (17 Agustus 1945)
-- 9a. Daftar nama negara:
SELECT country_name, date_of_independence
FROM wf_countries
WHERE (
    REGEXP_LIKE(date_of_independence, '^[0-9]{1,2}-[A-Za-z]{3}-[0-9]{4}$')
    AND TO_DATE(date_of_independence, 'DD-Mon-YYYY') < TO_DATE('17-Aug-1945', 'DD-Mon-YYYY')
)
OR date_of_independence IN ('24 May 1822', '3 September A.D. 301', '10th century', '660 B.C.')
ORDER BY country_name;

-- 9b. Total jumlah negara:
SELECT COUNT(*) AS total_negara_merdeka_sebelum_indonesia
FROM wf_countries
WHERE (
    REGEXP_LIKE(date_of_independence, '^[0-9]{1,2}-[A-Za-z]{3}-[0-9]{4}$')
    AND TO_DATE(date_of_independence, 'DD-Mon-YYYY') < TO_DATE('17-Aug-1945', 'DD-Mon-YYYY')
)
OR date_of_independence IN ('24 May 1822', '3 September A.D. 301', '10th century', '660 B.C.');

-- SOAL 10 [Bobot 15]
-- Tanggal Lahir: 27-07-2007 (Bulan: Juli / Jul)
-- Total negara yang bulan kemerdekaannya Juli dan umur negara sekarang 30-50 tahun
-- 10a. Daftar verifikasi negara & umurnya:
SELECT country_name,
       date_of_independence,
       TRUNC(MONTHS_BETWEEN(SYSDATE, TO_DATE(date_of_independence, 'DD-Mon-YYYY')) / 12) AS umur_negara_tahun
FROM wf_countries
WHERE REGEXP_LIKE(date_of_independence, '^[0-9]{1,2}-Jul-[0-9]{4}$')
  AND TRUNC(MONTHS_BETWEEN(SYSDATE, TO_DATE(date_of_independence, 'DD-Mon-YYYY')) / 12) BETWEEN 30 AND 50;

-- 10b. Total jumlah negara:
SELECT COUNT(*) AS total_negara_bulan_juli_umur_30_50
FROM wf_countries
WHERE REGEXP_LIKE(date_of_independence, '^[0-9]{1,2}-Jul-[0-9]{4}$')
  AND TRUNC(MONTHS_BETWEEN(SYSDATE, TO_DATE(date_of_independence, 'DD-Mon-YYYY')) / 12) BETWEEN 30 AND 50;

-- SOAL 11 [Bobot 5]
-- Negara-negara yang menggunakan mata uang EUR
SELECT country_name, currency_code
FROM wf_countries
WHERE currency_code = 'EUR';

-- SOAL 12 [Bobot 5]
-- Negara-negara yang data iklimnya mengandung kata COLD
SELECT country_name, climate
FROM wf_countries
WHERE UPPER(climate) LIKE '%COLD%';

-- SOAL 13 [Bobot 2.5]
-- 5 negara dengan elevasi tertinggi
SELECT country_name, highest_elevation
FROM wf_countries
ORDER BY highest_elevation DESC NULLS LAST
FETCH FIRST 5 ROWS ONLY;

-- SOAL 14 [Bobot 2.5]
-- 5 negara dengan elevasi terendah
SELECT country_name, lowest_elevation
FROM wf_countries
ORDER BY lowest_elevation ASC NULLS LAST
FETCH FIRST 5 ROWS ONLY;

-- SOAL 15 [Bobot 10]
-- Perbedaan elevasi negara ESTONIA dengan rata-rata elevasi negara di dunia
SELECT country_name,
       highest_elevation AS elevasi_estonia,
       ROUND((SELECT AVG(highest_elevation) FROM wf_countries), 2) AS rata_rata_dunia,
       ROUND(highest_elevation - (SELECT AVG(highest_elevation) FROM wf_countries), 2) AS selisih_elevasi
FROM wf_countries
WHERE UPPER(country_name) LIKE '%ESTONIA%';

-- SOAL 16 [Bobot 2.5]
-- Negara-negara yang berada di ASIA
SELECT c.country_name, r.region_name
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id
WHERE r.region_name LIKE '%Asia%'
ORDER BY r.region_name, c.country_name;

-- SOAL 17 [Bobot 2.5]
-- Negara-negara yang berada di EROPA
SELECT c.country_name, r.region_name
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id
WHERE r.region_name LIKE '%Europe%'
ORDER BY r.region_name, c.country_name;

-- SOAL 18 [Bobot 15]
-- Perbedaan TOTAL negara di ASIA dibandingkan TOTAL negara di EROPA
SELECT 
    COUNT(CASE WHEN r.region_name LIKE '%Asia%' THEN 1 END) AS total_negara_asia,
    COUNT(CASE WHEN r.region_name LIKE '%Europe%' THEN 1 END) AS total_negara_eropa,
    ABS(
        COUNT(CASE WHEN r.region_name LIKE '%Asia%' THEN 1 END) - 
        COUNT(CASE WHEN r.region_name LIKE '%Europe%' THEN 1 END)
    ) AS selisih_total_negara
FROM wf_countries c
JOIN wf_world_regions r ON c.region_id = r.region_id;