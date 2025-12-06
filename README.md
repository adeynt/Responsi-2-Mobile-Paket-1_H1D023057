# Responsi 2 Paket 1 Pemrograman Mobile
## Identitas

Nama: Adeyunita Rachmadhani

NIM: H1D023057

Shift Baru: E

Shift KRS: F

## Demo Aplikasi
<img src="https://github.com/user-attachments/assets/25755605-7ca7-41d7-95a3-29c2bdcfd35a" width="300">

## Spesifikasi API
Link Github API: https://github.com/adeynt/CI4_Responsi-2_-H1D023057
API dibangun menggunakan CodeIgniter 4 dan seluruh response menggunakan format standar berikut:
```
{
  "code": 200,
  "status": true,
  "data": ...
}
```
### 1. API Registrasi
Menggunakan endpoint `POST /registrasi`. API ini digunakan untuk membuat akun baru yang disimpan pada tabel member. Request body yqng digunakan adalah:
```
{
  "nama": "string",
  "email": "string",
  "password": "string"
}
```
#### Proses pada API Registrasi ini yaitu:
a. Password akan di-hash menggunakan password_hash().

b. Data disimpan melalui model MRegistrasi.

### 2. API Login
Menggunakan endpoint `POST /login`. API ini digunakan untuk autentikasi pengguna berdasarkan email & password. Request body yqng digunakan adalah:
```
{
  "email": "string",
  "password": "string"
}
```

#### Proses pada API Login ini yaitu:

a. Cari user berdasarkan email di tabel member.

b. Verifikasi password menggunakan: `password_verify()`. Jika cocok, sistem membuat token login acak dengan RandomString().

c. Token disimpan ke tabel member_token melalui MLogin.

d. Token digunakan untuk autentikasi di aplikasi Flutter.

### 3. API Tambah Produk
Menggunakan endpoint `POST /produk` API ini untuk menambah data produk baru ke tabel produk. Request body yqng digunakan adalah:
```
{
  "kode_produk": "string",
  "nama_produk": "string",
  "harga": int,
  "jumlah": int,
  "tgl_masuk": "string"
}
```

### 4. . API List Produk
Menggunakan endpoint `GET /produk` APi ini untuk mengambil seluruh data produk dari tabel produk.

### 5. API Detail Produk
Menggunakan endpoint `GET /produk/{id}` API ini untuk engambil data 1 produk berdasarkan ID.

### 6. API Update Produk
Menggunakan endpoint `PUT /produk/{id}` API ini untuk mengedit data produk sesuai ID. Request body yqng digunakan adalah:
```
{
  "kode_produk": "string",
  "nama_produk": "string",
  "harga": int,
  "jumlah": int,
  "tgl_masuk": "string"
}
```

### 7. API Hapus Produk
Menggunakan endpoint `DELETE /produk/{id}`API ini untuk menghapus data produk berdasarkan ID.

## Penjelasan
### 1. LoginBloc
Pada bagian LoginBloc, fungsi utamanya adalah menangani proses autentikasi user. Fungsi login(email, password) akan mengirim permintaan POST ke server dengan membawa email dan password yang dimasukkan pengguna. Data yang diterima dari server kemudian diubah menjadi objek Login agar dapat digunakan kembali di aplikasi. Intinya, blok ini berperan sebagai penghubung antara halaman login dan proses verifikasi akun yang dilakukan server.

### 2. LogoutBloc
LogoutBloc hanya memiliki satu fungsi, yaitu logout(). Fungsinya menghapus token dan ID pengguna yang disimpan di SharedPreferences. Dengan begitu, aplikasi benar-benar mengakhiri sesi login pengguna.

### 3. ProdukBloc
ProdukBloc berisi seluruh logika yang berhubungan langsung dengan fitur produk. Fungsi getProduks() digunakan untuk mengambil semua produk dari server menggunakan metode GET, lalu hasilnya diubah menjadi list objek Produk. Fungsi addProduk() dipakai untuk menambahkan produk baru dengan mengirim body berisi kode, nama, harga, jumlah, dan tanggal masuk kepada API. Untuk memperbarui data, fungsi updateProduk() mengirim permintaan PUT berdasarkan ID produk yang diedit. Sementara itu, deleteProduk() menghapus produk tertentu menggunakan metode DELETE. Secara keseluruhan, blok ini menjadi penghubung antara UI dan API untuk seluruh kebutuhan CRUD.

### 4. RegistrasiBloc
RegistrasiBloc digunakan saat pengguna melakukan pendaftaran akun baru. Fungsi registrasi(nama, email, password) akan mengirimkan data yang dimasukkan ke server melalui permintaan POST. Server kemudian membalas dengan data JSON yang dikonversi menjadi objek Registrasi. Bagian ini memastikan proses registrasi berjalan sederhana dan terstruktur.

### 5. ApiUrl
File ini berisi daftar alamat API. Setiap endpoint seperti login, registrasi, dan produk ditaruh dalam satu tempat agar mudah digunakan di seluruh aplikasi. Ini membuat kode lebih rapi dan mudah diubah sewaktu-waktu.

### 6. Api Helper
Bagian ini berisi fungsi standar untuk berkomunikasi dengan server. Ada empat metode: POST, GET, PUT, dan DELETE. Setiap request selalu menyertakan token otorisasi yang sebelumnya disimpan melalui SharedPreferences. Setelah menerima respons dari server, fungsi _returnResponse() akan menentukan bagaimana respons tersebut diproses, termasuk ketika terjadi error. File ini bertugas menstandarkan seluruh mekanisme request agar konsisten di seluruh aplikasi.

### 7. app_exception
Untuk memastikan error lebih mudah dipahami, file app_exception.dart menyediakan beberapa kelas exception seperti FetchDataException, BadRequestException, UnauthorisedException, dan InvalidInputException. Setiap jenis error diberikan pesan yang lebih mudah dimengerti oleh pengembang sehingga proses debugging jadi lebih cepat. Bagian ini membantu aplikasi tetap stabil ketika server memberikan respons yang tidak sesuai.

### 8. UserInfo
UserInfo dipakai untuk menyimpan data pengguna seperti token dan userID. Data ini disimpan di SharedPreferences sehingga aplikasi tetap ingat bahwa pengguna pernah login. Di dalamnya juga ada fungsi logout untuk menghapus semua data.

### 9. Model Login
Model Login digunakan untuk membaca hasil login dari server. Isinya meliputi kode status, token, ID pengguna, dan email. Model ini membantu agar data login tidak perlu diambil dalam bentuk JSON mentah.

### 10. Model Produk
Model Produk bertugas mengubah data produk dari server menjadi objek Produk. Objek ini berisi id, kode produk, nama, harga, jumlah, dan tanggal masuk. Bagian ini mempermudah tampilan daftar produk dan form edit produk.

### 11. Model Registrasi
Model ini menyimpan hasil respon setelah pengguna melakukan pendaftaran. Biasanya hanya berisi kode, status, dan pesan dari server. Tujuannya agar data registrasi lebih mudah diolah di halaman UI.

### 12. Bagian UI
Halaman Login menerima input pengguna lalu memanggil LoginBloc untuk melakukan autentikasi. Jika berhasil, token disimpan dan pengguna diarahkan ke ProdukPage.
Halaman Registrasi menampilkan form pendaftaran dan mengirim data ke server melalui RegistrasiBloc. ProdukPage menampilkan semua produk yang diambil dari API, menyediakan tombol untuk menambah produk, serta menyediakan menu logout.
ProdukForm digunakan untuk menambah atau mengedit produk, tergantung apakah data lama ikut dikirim atau tidak. Sementara itu, halaman Detail Produk menampilkan informasi lengkap satu produk serta menyediakan tombol edit dan hapus.
