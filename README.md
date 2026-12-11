# Praktikum 3 - To-Do List dengan Cloud Firestore

## Fitur

- Login dan daftar akun dengan Firebase Authentication
- Logout pengguna
- Penyimpanan tugas per akun pada `users/{uid}/tasks`
- Tambah, baca real-time, ubah status, edit judul, dan hapus tugas
- Tampilan tanggal pembuatan tugas
- Tema, card, ikon, dan kondisi daftar kosong yang konsisten

## Konfigurasi Firebase

1. Aktifkan Email/Password pada `Firebase Console > Authentication > Sign-in method`.
2. Firestore Database sudah dibuat pada database `(default)`.
3. Security rules sudah dideploy ke:

```text
todo-firestore-praktik3
```

## Menjalankan

```powershell
flutter pub get
flutter run
```
