# Sistem Interaktif Quiz Assembly x86

Sistem Interaktif Quiz adalah aplikasi kuis berbasis DOS yang dibuat menggunakan bahasa Assembly x86 (16-bit). Program ini berjalan pada lingkungan DOS atau emulator seperti DOSBox dan menyediakan kuis interaktif mengenai dasar-dasar komputer, arsitektur CPU, sistem operasi DOS, dan bahasa Assembly.

## Fitur

- Menu utama interaktif
- 15 soal pilihan ganda (A, B, C, D)
- Validasi input pengguna
- Konversi otomatis huruf kecil menjadi huruf kapital
- Sistem penilaian otomatis
- Penyimpanan skor terakhir selama program berjalan
- Tampilan feedback jawaban benar atau salah
- Tampilan skor akhir setelah kuis selesai

## Tampilan Menu

```text
=============================================
       SISTEM INTERAKTIF QUIZ
=============================================
1. Mulai Kuis Interaktif
2. Lihat Skor Terakhir
3. Keluar
=============================================
```

## Materi Kuis

Soal yang tersedia meliputi:

- CPU (Central Processing Unit)
- RAM dan ROM
- Register x86
- Interrupt DOS
- Emulator DOSBox
- Bahasa Assembly
- ALU (Arithmetic Logic Unit)
- Instruksi Assembly (MOV, JMP, INC)
- Sistem bilangan Heksadesimal
- Dasar sistem operasi DOS

## Sistem Penilaian

| Keterangan | Nilai |
|------------|--------|
| Jawaban Benar | +100 |
| Jawaban Salah | 0 |
| Total Soal | 15 |
| Nilai Maksimum | 1500 |

## Persyaratan

- DOSBox
- EMU8086 (opsional)
- MASM / TASM Assembler

## Cara Menjalankan

### Menggunakan DOSBox

1. Install DOSBox.
2. Salin file source Assembly ke folder kerja.
3. Mount folder pada DOSBox.

```dos
mount c c:\assembly
c:
```

4. Compile program.

Contoh menggunakan TASM:

```dos
tasm quiz.asm
tlink quiz.obj
quiz.exe
```

Atau menggunakan MASM:

```dos
masm quiz.asm;
link quiz.obj;
quiz.exe
```

## Struktur Program

### Menu Utama

Menampilkan pilihan:

- Mulai Kuis
- Lihat Skor Terakhir
- Keluar Program

### Modul Utama

| Prosedur | Fungsi |
|-----------|---------|
| AMBIL_JAWABAN | Mengambil dan memvalidasi jawaban pengguna |
| CLEAR_SCREEN | Membersihkan layar menggunakan INT 10h |
| JEDA | Menunggu input pengguna sebelum lanjut |
| TAMPIL_ANGKA | Menampilkan nilai skor ke layar |

## Teknologi yang Digunakan

- Assembly x86 16-bit
- DOS Interrupt 21h
- BIOS Interrupt 10h
- Emulator DOSBox

## Konsep yang Dipelajari

- Struktur program Assembly
- Penggunaan register
- Percabangan (JMP, JE)
- Procedure dan CALL
- Input/output menggunakan Interrupt DOS
- Manipulasi karakter ASCII
- Perhitungan skor menggunakan variabel memori

## Screenshot

Tambahkan screenshot program di sini setelah dijalankan pada DOSBox.

## Author

**Hillal Arzabilly**

Proyek ini dibuat sebagai tugas pembelajaran Bahasa Assembly x86 dan implementasi sistem kuis interaktif berbasis DOS.

## License

Project ini dapat digunakan untuk keperluan pembelajaran dan pengembangan akademik.
