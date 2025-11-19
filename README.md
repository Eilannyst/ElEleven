1. Jelaskan mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON? Apa konsekuensinya jika langsung memetakan Map<String, dynamic> tanpa model (terkait validasi tipe, null-safety, maintainability)?
> Model = kontrak, karena menjamin tipe data, mengurus fromJson/toJson, dan membuat kode bersih. Kalau hanya menggunakan Map<String, dynamic> langsung akan merepotkan karena setiap kali pakai data harus cek apakah key ada, apakah nilainya int/ String/ null, dan hal tsb membuat UI penuh if/tryParse yang mengganggu. Selain itu, sulit utk maintain jika backend berubah, perlu untuk mengupdate banyak tempat. Dengan model, semua parsing dan fallback ada di satu tempat, mudah untuk di-test, dan null-safety lebih terjaga karena bisa tandain field required atau nullable jelas.

2. Apa fungsi package http dan CookieRequest dalam tugas ini? Jelaskan perbedaan peran http vs CookieRequest.
> http itu tool dasar untuk mengirim request biasa, seperti GET/POST tanpa mengurus login state. Cocok buat fetch data publik.
Sementara CookieRequest sudah dibungkus supaya bisa otomatis menyimpan cookie dari Django (sessionID) jadi status login tetap kejaga. Jadi, setiap request berikutnya langsung bawa cookie login tanpa perlu kita atur manual. 

3. Jelaskan mengapa instance CookieRequest perlu untuk dibagikan ke semua komponen di aplikasi Flutter!
> Karena CookieRequest menyimpan cookie login-nya di satu instance. Kalau tiap page bikin instance baru, session-nya hilang dan Django akan menganggap user belum login. Dengan satu instance yang dishare lewat Provider, semua page punya akses status login, bisa ngirim request terautentikasi, dan app jadi konsisten.

4. Jelaskan konfigurasi konektivitas yang diperlukan agar Flutter dapat berkomunikasi dengan Django. Mengapa kita perlu menambahkan 10.0.2.2 pada ALLOWED_HOSTS, mengaktifkan CORS dan pengaturan SameSite/cookie, dan menambahkan izin akses internet di Android? Apa yang akan terjadi jika konfigurasi tersebut tidak dilakukan dengan benar?
> Agar Flutter bisa berkomunikasi dg Django, Django harus mengizinkan host emulator. Emulator Android menggunakan alamat khusus 10.0.2.2 agar nyambung ke komputer host, jadi alamat itu wajib dimasukin ke ALLOWED_HOSTS.
> CORS harus diaktifkan karena Flutter dianggap “origin lain”, jadi Django butuh whitelist origin tersebut. Cookie login juga harus diatur (SameSite=None, Secure=True) supaya cookie bisa dikirim dari request luar browser. Di Android juga wajib aktifin permission internet di manifest. Jika salah satu konfigurasi miss, request bisa gagal 403, cookie tidak terkirim, atau bahkan tidak bisa connect sama sekali.

5. Jelaskan mekanisme pengiriman data mulai dari input hingga dapat ditampilkan pada Flutter.
> User mengisi form → Flutter mengumpulkan datanya → dikirim via POST ke Django (pakai CookieRequest jika butuh login, atau http kalau publik) → Django proses dan simpan ke database → Django mengembalikan respons JSON → Flutter terima JSON → di-convert ke model Dart → ditampilin di UI. 

6. Jelaskan mekanisme autentikasi dari login, register, hingga logout. Mulai dari input data akun pada Flutter ke Django hingga selesainya proses autentikasi oleh Django dan tampilnya menu pada Flutter.
> Register: Flutter kirim data form → Django cek validasi → jika valid, buat user baru → Flutter dapet respons sukses.
> Login: Flutter kirim username/password via CookieRequest → Django verifikasi → Django kasih sessionID lewat cookie → CookieRequest nyimpen cookie itu → semua request berikutnya otomatis authenticated.
> Logout: Flutter kirim request logout → Django hapus session → CookieRequest hapus cookie juga → UI Flutter balik ke halaman login. Jadi state login dijaga lewat cookie, bukan token.

7. Jelaskan bagaimana cara kamu mengimplementasikan checklist di atas secara step-by-step! (bukan hanya sekadar mengikuti tutorial).
> Saya mulai dengan mengecek terlebih dahulu apakah Django yang dideploy sudah bisa diakses atau belum, jika belum, Flutter tidak akan bisa sinkron. Setelah itu, saya membuat register di Flutter, baru membuat login dan menyambungkannya ke Django dengan CookieRequest. Ketika login jalan, saya membuat model Dart sesuai field item di Django agar parsing data rapi. Lalu, saya membuat halaman list item yang menarik data dari endpoint JSON, dan halaman detail yang muncul ketika card ditekan. Terakhir, saya menambah filter supaya yang muncul hanya item milik user yang login, memanfaatkan session dari CookieRequest. 