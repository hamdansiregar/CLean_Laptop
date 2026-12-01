# CLean_Laptop
Skrip batch otomatis untuk membersihkan file sampah Windows (User Temp, Windows Temp, Prefetch), mengosongkan Recycle Bin, menjalankan Disk Cleanup, serta me-reset cache DNS dan jaringan. Dilengkapi tampilan progress bar dan pengecekan hak akses Administrator.

#### 🚀 Cara Menggunakan

1. **Unduh atau Buat File** 

  * Unduh file .bat dari repositori ini, **atau** salin kode skrip lalu simpan menggunakan Notepad dengan nama Pembersih_Sistem.bat (pastikan *Save as type* diubah menjadi **All Files**).
2. **Jalankan sebagai Administrator** 

  * Klik kanan pada file .bat yang telah disimpan.
  * Pilih menu **Run as administrator** (Wajib, agar skrip memiliki izin untuk membersihkan folder sistem Windows dan me-reset jaringan).
  * Klik **Yes** jika muncul jendela konfirmasi *User Account Control (UAC)*.
3. **Tunggu Proses Selesai** 

  * Jendela Command Prompt akan menampilkan *progress bar* dari 0% hingga 100%.
  * Biarkan proses berjalan otomatis (jendela Disk Cleanup akan muncul sebentar pada tahap akhir).
  * Setelah mencapai 100%, jendela akan tertutup secara otomatis dalam 4 detik.

**⚠️ Catatan Penting:** 

* **Restart PC:** Karena skrip ini menjalankan perintah netsh winsock reset, disarankan untuk **me-restart komputer** setelah pembersihan selesai agar pengaturan jaringan diterapkan secara optimal.
* **Recycle Bin:** Pastikan tidak ada file penting di dalam *Recycle Bin* sebelum menjalankan skrip ini karena isinya akan dikosongkan secara permanen.
