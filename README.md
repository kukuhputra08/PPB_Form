# 📱 Flutter Row Column Form App

Aplikasi Flutter sederhana untuk menampilkan gambar dari internet dan menerima input jawaban dari pengguna menggunakan **Form** dan akan reset.

<img width="414" height="928" alt="image" src="https://github.com/user-attachments/assets/b3ec4406-bddf-4797-bdb9-52ce02c0fa16" />


---

## 🧱 Struktur Widget

```
MaterialApp
 └── Scaffold
      ├── AppBar
      └── Column
           ├── Gambar (AspectRatio + Image.network)
           ├── Pertanyaan
           └── Form
                ├── TextFormField
                ├── Tombol Submit
                └── Hasil Jawaban
```

---

### Layout

* `Column` → menyusun widget secara vertikal
* `Container` → mengatur margin, padding, dan warna


### 🧾 Form & Validasi

Menggunakan:

* `Form`
* `GlobalKey<FormState>`
* `TextFormField`

---

## 🔍 Alur Form

```dart
if (_formKey.currentState!.validate()) {
  _formKey.currentState!.save();
  _formKey.currentState!.reset();
}
```

### Penjelasan:

* `validate()` → cek apakah input valid
* `save()` → simpan input ke variabel
* `reset()` → kosongkan form setelah submit


## Cara Menjalankan

```bash
flutter pub get
flutter run
```

---


## 🎯 Tujuan Pembelajaran

Project ini membantu memahami:

* Perbedaan `StatelessWidget` vs `StatefulWidget`
* Cara kerja Form di Flutter
* Validasi input user
* Penggunaan layout dasar (Column, Container)
* Menampilkan data secara dinamis

---

## 🧠 Catatan

* `reset()` akan mengosongkan input setelah submit
* Jika ingin input tetap ada, hapus `reset()`
* Pastikan `TextFormField` selalu dibungkus dengan `Form`


