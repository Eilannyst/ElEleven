 1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.
    > Widget tree adalah pohon struktur tampilan aplikasi Flutter.Semua yang kita lihat di layar (teks, tombol, gambar, layout, dsb) merupakan widget yang tersusun, seperti pohon. Hubungan widget induk (parent) yang punya anak (child) contohnya adalah :

    Scaffold(                       --> Parent
    body: Center(                   --> Child Scaffold
        child: Text("Halo!"),       --> Child Center
    ),
    )

 2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.
> MaterialApp → inisialisasi aplikasi Flutter (ngatur tema, route, dll)
> Scaffold → kerangka dasar halaman (ada appbar, body, floating button)
> AppBar → bagian header di atas layar
> Text → menampilkan tulisan
> Column / Row → menyusun widget secara vertikal atau horizontal
> Container → kotak serbaguna, bisa diatur warna, margin, padding, dll
> ElevatedButton → tombol yang bisa diklik
> Image → menampilkan gambar
> ListView → menampilkan list panjang yang bisa discroll

 3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.
    > MaterialApp  adalah pembungkus utama (root) aplikasi Flutter berbasis Material Design.
    Material App mengatur:
    1. tema warna,
    2. route (navigasi antar halaman),
    3. title aplikasi,
    4. home page.

    Oleh karena itu, Material App sering dipakai di root agar seluruh tampilan mengikuti gaya Material Design dari Google.

 4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?
 > StatelessWidget adalah widget yang statis, tidak bisa berubah setelah dibuat. Misalnya, teks judul atau ikon yang hanya tampil dan tidak ada interaksi. Sedangkan StatefulWidget itu kebalikannya, dia bisa berubah-ubah karena punya state. Contohnya, tombol counter yang angkanya naik tiap diklik atau checkbox yang bisa dicentang. StatelessWidget digunakan jika tampilannya memang tidak perlu update, tetapi jika butuh perubahan data atau interaksi user yang membuat tampilan berubah, pakai StatefulWidget.

 5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?
 > BuildContext ini seperti alamat atau lokasi widget di pohon widget Flutter. BuildContext memungkinakan akses widget lain yang ada di atasnya, misalnya mau ambil tema aplikasi, navigasi ke halaman lain, atau akses data dari InheritedWidget. Di method build, context ini otomatis dikasih sebagai parameter dan bisa langsung pakai buat hal-hal kayak Theme.of(context) atau Navigator.of(context). Tanpa context, akan ada kesulitan komunikasi antar widget.
 
 6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".
 > Hot reload adalah fitur di Flutter yang membantu melihat perubahan kode langsung tanpa kehilangan state aplikasi yang lagi jalan. Misalnya, ketika sedang isi form dan mengubah warna tombol di kode, maka cukup hot reload dan warnanya langsung berubah tanpa data form hilang. Sedangkan hot restart itu lebih ekstrem, dia restart ulang aplikasi dari awal dan semua state hilang, tapi tetep lebih cepat dari build ulang full aplikasi. Hot restart biasanya dipake jika mengubah sesuatu yang fundamental, seperti inisialisasi di main() atau ubah dependensi.