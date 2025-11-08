1. Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?
> Navigator.push() : halaman sebelumnya masih ada di tumpukan (stack) dan bisa balik lagi pakai tombol back.
Sedangkan Navigator.pushReplacement() : halaman sebelumnya dihapus dari stack dan kita tidak bisa balik lagi pakai back button.

> Di aplikasi ElEleven Football Shop, saya menggunakan Navigator.push() untuk pindah ke halaman tambah produk agar nanti setelah isi form, user bisa balik lagi ke beranda.
Jika mau langsung ganti halaman setelah login (tanpa bisa balik ke login screen), baru cocok pakai Navigator.pushReplacement().

2. Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?
> Di Flutter, Scaffold seperti kerangka utama halaman, saya meletakkan AppBar di atas, Drawer di samping, dan body buat isi konten utama.
Dengan menggunakan struktur ini, semua halaman di Football Shop memiliki gaya dan layout yang konsisten, tidak perlu nyusun ulang dari nol tiap kali bikin screen baru.
Contohnya: halaman utama dan halaman form produk dua-duanya pakai Scaffold dan AppBar agar tetap kelihatan satu “brand” yang sama, plus Drawer supaya user bisa navigasi ke menu lain dengan mudah.

3. Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.
> Padding, SingleChildScrollView, dan ListView sangat membantu dalam pembuatan tampilan form yang rapi, fleksibel, dan bisa di-scroll waktu form-nya panjang.

   > Padding membuat jarak antar elemen jadi sesuai, tidak dempet-dempetan.
   > SingleChildScrollView penting banget di halaman form tambah produk agar semua input tetap bisa di-scroll ke atas saat user membuka keyboard atau menggunakan handphone.
   > ListView bisa dipakai untuk menampilkan banyak item produk dengan layout yang efisien.

> Contohnya di aplikasi ElEleven, di halaman form sudah saya bungkus semua TextFormField dalam SingleChildScrollView agar tidak overflow saat mengisi data produk.

4. Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?
> Saya menyesuaikan warna tema di ThemeData (di file main.dart), seperti warna hijau atau biru yang identik sama lapangan dan jersey.
Selain itu, tombol-tombol utama juga saya beri warna khas (biru untuk semua produk, hijau untuk produk saya, merah untuk tambah produk) supaya tetap serasi dan dapat dibedakan, tetapi punya fungsi visual yang jelas.