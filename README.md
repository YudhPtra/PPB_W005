# Laporan Project: Aplikasi Notes - Integrasi Flutter & Firebase
| Nama | NRP |
| :--- | :--- |
| Yudha Putra Dwinanda | 5025231049 |

## 1. Sistem Autentikasi User
Fitur ini menjamin bahwa setiap user memiliki ruang penyimpanan catatan yang aman dan personal.

### A. Registrasi Pengguna
User baru mendaftarkan akun menggunakan email dan password. Data ini akan langsung tervalidasi dan tersimpan secara otomatis di sistem database Firebase Authentication.

**Tampilan Registrasi di Aplikasi:**
![alt text](image.png)

**Verifikasi Data di Firebase Console:**
![alt text](image-1.png)

### B. Akses Masuk (Login)
Proses login dilengkapi dengan validasi kredensial. Jika kombinasi email/password salah, aplikasi akan memberikan peringatan melalui SnackBar agar user dapat mencoba kembali.

**Skenario Login Berhasil:**
![alt text](image-3.png)

**Skenario Login Gagal (Error):**
![alt text](image-2.png)

---

## 2. Manajemen Catatan (CRUD Firestore)
Data catatan dikelola secara real-time dan ditampilkan menggunakan **GridView** agar terlihat lebih rapi dan modern.

### A. Input Data Baru (Create)
User menambahkan catatan melalui tombol plus di kanan bawah.

* **Field Data:** Title, Content, Label, dan Tanggal(otomatis).

**Proses Input Data:**
![alt text](image-4.png)

**Database Firebase**
![alt text](image-5.png)

**Sorting:**
![alt text](image-8.png)

### B. Pembaruan & Penghapusan (Update & Delete)
Setiap catatan memiliki akses cepat untuk diedit isinya atau dihapus secara permanen dari Cloud Firestore jika sudah tidak dibutuhkan lagi.

**Proses Edit Data:**
![alt text](image-6.png)

**Database Firebase**
![alt text](image-7.png)

**Proses Hapus Data:**
![alt text](image-9.png)

---

## 3. Detail Struktur Data
Setiap dokumen catatan dalam koleksi `notes` memiliki struktur data sebagai berikut:

* **Title (String):** Judul utama catatan.
* **Content (String):** Detail atau isi dari catatan.
* **Label (String):** Kategori pendukung.
* **Tgl (Timestamp):** Waktu pembuatan detail (Format: Jam:Menit:Detik - Tanggal).