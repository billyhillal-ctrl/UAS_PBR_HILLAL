
ORG 100h

MAIN PROC

    JMP START_APP

    garis           DB 13,10,"=============================================$"
    judul_app       DB 13,10,"       SISTEM INTERAKTIF QUIZ - HILLAL ARZABILLY      $"
    menu_1          DB 13,10," 1. Mulai Kuis Interaktif                    $"
    menu_2          DB 13,10," 2. Lihat Skor Terakhir                      $"
    menu_3          DB 13,10," 3. Keluar                                   $"
    pilih_opsi      DB 13,10," Pilih opsi (1-3): $"
    pesan_error     DB 13,10," Input tidak valid! Silakan coba lagi. [Tekan Enter]$"
    
    aturan_1        DB 13,10," Selamat Datang di Kuis Interaktif!$"
    aturan_2        DB 13,10," Jawab dengan menekan huruf A, B, C, atau D.$"
    pemberitahuan   DB 13,10," Tekan Enter untuk lanjut...$"
    
    
    q1              DB 13,10,13,10,"1. Apa kepanjangan dari CPU?$"
    q1_a            DB 13,10,"   A. Central Processing Unit$"
    q1_b            DB 13,10,"   B. Central Power Unit$"
    q1_c            DB 13,10,"   C. Computer Processing User$"
    q1_d            DB 13,10,"   D. Control Processing Unit$"
    ans1            DB 'A'
    
    q2              DB 13,10,13,10,"2. Manakah yang merupakan memori Volatile?$"
    q2_a            DB 13,10,"   A. Harddisk$"
    q2_b            DB 13,10,"   B. ROM$"
    q2_c            DB 13,10,"   C. RAM$"
    q2_d            DB 13,10,"   D. Flashdisk$"
    ans2            DB 'C'
    
    q3              DB 13,10,13,10,"3. Register 16-bit yang berfungsi sebagai Counter adalah?$"
    q3_a            DB 13,10,"   A. AX$"
    q3_b            DB 13,10,"   B. BX$"
    q3_c            DB 13,10,"   C. CX$"
    q3_d            DB 13,10,"   D. DX$"
    ans3            DB 'C'

    q4              DB 13,10,13,10,"4. Interupsi DOS untuk menampilkan string (AH=09h) menggunakan INT berapa?$"
    q4_a            DB 13,10,"   A. INT 10h$"
    q4_b            DB 13,10,"   B. INT 21h$"
    q4_c            DB 13,10,"   C. INT 13h$"
    q4_d            DB 13,10,"   D. INT 16h$"
    ans4            DB 'B'

    q5              DB 13,10,13,10,"5. Emulator yang digunakan untuk menjalankan program ini adalah?$"
    q5_a            DB 13,10,"   A. DOSBox$"
    q5_b            DB 13,10,"   B. VMware$"
    q5_c            DB 13,10,"   C. VirtualBox$"
    q5_d            DB 13,10,"   D. QEMU$"
    ans5            DB 'A'

    q6              DB 13,10,13,10,"6. Manakah dari berikut ini yang merupakan bahasa pemrograman tingkat rendah?$"
    q6_a            DB 13,10,"   A. Python$"
    q6_b            DB 13,10,"   B. C++$"
    q6_c            DB 13,10,"   C. Assembly$"
    q6_d            DB 13,10,"   D. Java$"
    ans6            DB 'C'

    q7              DB 13,10,13,10,"7. Register data yang sering disebut sebagai 'Accumulator' adalah?$"
    q7_a            DB 13,10,"   A. AX$"
    q7_b            DB 13,10,"   B. BX$"
    q7_c            DB 13,10,"   C. CX$"
    q7_d            DB 13,10,"   D. DX$"
    ans7            DB 'A'

    q8              DB 13,10,13,10,"8. Berapa ukuran memori dari register AH pada arsitektur x86 16-bit?$"
    q8_a            DB 13,10,"   A. 4 bit$"
    q8_b            DB 13,10,"   B. 8 bit$"
    q8_c            DB 13,10,"   C. 16 bit$"
    q8_d            DB 13,10,"   D. 32 bit$"
    ans8            DB 'B'

    q9              DB 13,10,13,10,"9. Perintah untuk menyalin data dari satu lokasi ke lokasi lain dalam Assembly adalah?$"
    q9_a            DB 13,10,"   A. ADD$"
    q9_b            DB 13,10,"   B. CMP$"
    q9_c            DB 13,10,"   C. MOV$"
    q9_d            DB 13,10,"   D. JMP$"
    ans9            DB 'C'

    q10             DB 13,10,13,10,"10. Sistem bilangan yang berbasis 16 disebut bilangan apa?$"
    q10_a           DB 13,10,"    A. Biner$"
    q10_b           DB 13,10,"    B. Oktal$"
    q10_c           DB 13,10,"    C. Desimal$"
    q10_d           DB 13,10,"    D. Heksadesimal$"
    ans10           DB 'D'

    q11             DB 13,10,13,10,"11. Perintah JMP dalam Assembly digunakan untuk melakukan operasi apa?$"
    q11_a           DB 13,10,"    A. Lompatan tanpa syarat (Unconditional Jump)$"
    q11_b           DB 13,10,"    B. Perbandingan data$"
    q11_c           DB 13,10,"    C. Penjumlahan aritmatika$"
    q11_d           DB 13,10,"    D. Mengakhiri program secara paksa$"
    ans11           DB 'A'

    q12             DB 13,10,13,10,"12. Karakter '$' di akhir string pada fungsi cetak DOS AH=09h berfungsi sebagai?$"
    q12_a           DB 13,10,"    A. Simbol mata uang$"
    q12_b           DB 13,10,"    B. Karakter penanda akhir string (Terminator)$"
    q12_c           DB 13,10,"    C. Penanda teks berwarna$"
    q12_d           DB 13,10,"    D. Karakter spasi kosong$"
    ans12           DB 'B'

    q13             DB 13,10,13,10,"13. Komponen CPU yang bertugas melakukan perhitungan matematika dan logika adalah?$"
    q13_a           DB 13,10,"    A. Control Unit$"
    q13_b           DB 13,10,"    B. Register$"
    q13_c           DB 13,10,"    C. ALU (Arithmetic Logic Unit)$"
    q13_d           DB 13,10,"    D. RAM$"
    ans13           DB 'C'

    q14             DB 13,10,13,10,"14. Instruksi INC dalam bahasa rakitan berfungsi untuk?$"
    q14_a           DB 13,10,"    A. Mengurangi nilai dengan satu$"
    q14_b           DB 13,10,"    B. Menambah nilai dengan satu (Increment)$"
    q14_c           DB 13,10,"    C. Membagi nilai data$"
    q14_d           DB 13,10,"    D. Mengalikan dua variabel$"
    ans14           DB 'B'

    q15             DB 13,10,13,10,"15. Fungsi 'INT 20h' atau 'AH=4Ch' digunakan untuk apa pada DOS?$"
    q15_a           DB 13,10,"    A. Membaca input dari keyboard$"
    q15_b           DB 13,10,"    B. Menghapus tampilan layar monitor$"
    q15_c           DB 13,10,"    C. Mengakhiri program dan kembali ke DOS prompt$"
    q15_d           DB 13,10,"    D. Mencetak satu karakter ke printer$"
    ans15           DB 'C'
    
   
    msg_input       DB 13,10," Jawaban Anda (A/B/C/D): $"
    msg_benar       DB 13,10," [+] JAWABAN ANDA BENAR!$"
    msg_salah       DB 13,10," [-] JAWABAN ANDA SALAH!$"
    
    msg_hasil       DB 13,10,13,10," === KUIS SELESAI ===$"
    msg_skor_akhir  DB 13,10," Skor Akhir Anda: $"
    msg_terakhir    DB 13,10," Skor Kuis Sebelumnya: $"
    peratus         DB " / 1500$"  ; Nilai maksimum berubah jadi 1500 karena ada 15 soal
    
    skor            DW 0
    skor_terakhir   DW 0
    input_user      DB ?

START_APP:

MENU_UTAMA:
    CALL CLEAR_SCREEN
    
    LEA DX, garis
    MOV AH, 09h
    INT 21h
    LEA DX, judul_app
    INT 21h
    LEA DX, garis
    INT 21h
    LEA DX, menu_1
    INT 21h
    LEA DX, menu_2
    INT 21h
    LEA DX, menu_3
    INT 21h
    LEA DX, garis
    INT 21h
    LEA DX, pilih_opsi
    INT 21h
    
    MOV AH, 01h
    INT 21h
    
    CMP AL, '1'
    JE JMP_KUIS
    CMP AL, '2'
    JE JMP_SKOR
    CMP AL, '3'
    JE KELUAR_APP
    
    LEA DX, pesan_error
    MOV AH, 09h
    INT 21h
    MOV AH, 01h
    INT 21h
    JMP MENU_UTAMA

JMP_KUIS:
    JMP PROSES_KUIS
JMP_SKOR:
    JMP LIHAT_SKOR

PROSES_KUIS:
    MOV skor, 0 
    CALL CLEAR_SCREEN
    
    LEA DX, aturan_1
    MOV AH, 09h
    INT 21h
    LEA DX, aturan_2
    INT 21h
    LEA DX, pemberitahuan
    INT 21h
    
    MOV AH, 07h
    INT 21h
    
    ; --- SOAL 1 ---
    CALL CLEAR_SCREEN
    LEA DX, q1
    MOV AH, 09h
    INT 21h
    LEA DX, q1_a
    INT 21h
    LEA DX, q1_b
    INT 21h
    LEA DX, q1_c
    INT 21h
    LEA DX, q1_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans1
    JE BENAR_1
    LEA DX, msg_salah
    JMP TAMPIL_FB_1
BENAR_1:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_1:
    MOV AH, 09h
    INT 21h
    CALL JEDA
    
    ; --- SOAL 2 ---
    CALL CLEAR_SCREEN
    LEA DX, q2
    MOV AH, 09h
    INT 21h
    LEA DX, q2_a
    INT 21h
    LEA DX, q2_b
    INT 21h
    LEA DX, q2_c
    INT 21h
    LEA DX, q2_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans2
    JE BENAR_2
    LEA DX, msg_salah
    JMP TAMPIL_FB_2
BENAR_2:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_2:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 3 ---
    CALL CLEAR_SCREEN
    LEA DX, q3
    MOV AH, 09h
    INT 21h
    LEA DX, q3_a
    INT 21h
    LEA DX, q3_b
    INT 21h
    LEA DX, q3_c
    INT 21h
    LEA DX, q3_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans3
    JE BENAR_3
    LEA DX, msg_salah
    JMP TAMPIL_FB_3
BENAR_3:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_3:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 4 ---
    CALL CLEAR_SCREEN
    LEA DX, q4
    MOV AH, 09h
    INT 21h
    LEA DX, q4_a
    INT 21h
    LEA DX, q4_b
    INT 21h
    LEA DX, q4_c
    INT 21h
    LEA DX, q4_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans4
    JE BENAR_4
    LEA DX, msg_salah
    JMP TAMPIL_FB_4
BENAR_4:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_4:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 5 ---
    CALL CLEAR_SCREEN
    LEA DX, q5
    MOV AH, 09h
    INT 21h
    LEA DX, q5_a
    INT 21h
    LEA DX, q5_b
    INT 21h
    LEA DX, q5_c
    INT 21h
    LEA DX, q5_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans5
    JE BENAR_5
    LEA DX, msg_salah
    JMP TAMPIL_FB_5
BENAR_5:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_5:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 6 ---
    CALL CLEAR_SCREEN
    LEA DX, q6
    MOV AH, 09h
    INT 21h
    LEA DX, q6_a
    INT 21h
    LEA DX, q6_b
    INT 21h
    LEA DX, q6_c
    INT 21h
    LEA DX, q6_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans6
    JE BENAR_6
    LEA DX, msg_salah
    JMP TAMPIL_FB_6
BENAR_6:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_6:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 7 ---
    CALL CLEAR_SCREEN
    LEA DX, q7
    MOV AH, 09h
    INT 21h
    LEA DX, q7_a
    INT 21h
    LEA DX, q7_b
    INT 21h
    LEA DX, q7_c
    INT 21h
    LEA DX, q7_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans7
    JE BENAR_7
    LEA DX, msg_salah
    JMP TAMPIL_FB_7
BENAR_7:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_7:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 8 ---
    CALL CLEAR_SCREEN
    LEA DX, q8
    MOV AH, 09h
    INT 21h
    LEA DX, q8_a
    INT 21h
    LEA DX, q8_b
    INT 21h
    LEA DX, q8_c
    INT 21h
    LEA DX, q8_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans8
    JE BENAR_8
    LEA DX, msg_salah
    JMP TAMPIL_FB_8
BENAR_8:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_8:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 9 ---
    CALL CLEAR_SCREEN
    LEA DX, q9
    MOV AH, 09h
    INT 21h
    LEA DX, q9_a
    INT 21h
    LEA DX, q9_b
    INT 21h
    LEA DX, q9_c
    INT 21h
    LEA DX, q9_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans9
    JE BENAR_9
    LEA DX, msg_salah
    JMP TAMPIL_FB_9
BENAR_9:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_9:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 10 ---
    CALL CLEAR_SCREEN
    LEA DX, q10
    MOV AH, 09h
    INT 21h
    LEA DX, q10_a
    INT 21h
    LEA DX, q10_b
    INT 21h
    LEA DX, q10_c
    INT 21h
    LEA DX, q10_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans10
    JE BENAR_10
    LEA DX, msg_salah
    JMP TAMPIL_FB_10
BENAR_10:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_10:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 11 ---
    CALL CLEAR_SCREEN
    LEA DX, q11
    MOV AH, 09h
    INT 21h
    LEA DX, q11_a
    INT 21h
    LEA DX, q11_b
    INT 21h
    LEA DX, q11_c
    INT 21h
    LEA DX, q11_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans11
    JE BENAR_11
    LEA DX, msg_salah
    JMP TAMPIL_FB_11
BENAR_11:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_11:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 12 ---
    CALL CLEAR_SCREEN
    LEA DX, q12
    MOV AH, 09h
    INT 21h
    LEA DX, q12_a
    INT 21h
    LEA DX, q12_b
    INT 21h
    LEA DX, q12_c
    INT 21h
    LEA DX, q12_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans12
    JE BENAR_12
    LEA DX, msg_salah
    JMP TAMPIL_FB_12
BENAR_12:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_12:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 13 ---
    CALL CLEAR_SCREEN
    LEA DX, q13
    MOV AH, 09h
    INT 21h
    LEA DX, q13_a
    INT 21h
    LEA DX, q13_b
    INT 21h
    LEA DX, q13_c
    INT 21h
    LEA DX, q13_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans13
    JE BENAR_13
    LEA DX, msg_salah
    JMP TAMPIL_FB_13
BENAR_13:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_13:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 14 ---
    CALL CLEAR_SCREEN
    LEA DX, q14
    MOV AH, 09h
    INT 21h
    LEA DX, q14_a
    INT 21h
    LEA DX, q14_b
    INT 21h
    LEA DX, q14_c
    INT 21h
    LEA DX, q14_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans14
    JE BENAR_14
    LEA DX, msg_salah
    JMP TAMPIL_FB_14
BENAR_14:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_14:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; --- SOAL 15 ---
    CALL CLEAR_SCREEN
    LEA DX, q15
    MOV AH, 09h
    INT 21h
    LEA DX, q15_a
    INT 21h
    LEA DX, q15_b
    INT 21h
    LEA DX, q15_c
    INT 21h
    LEA DX, q15_d
    INT 21h
    CALL AMBIL_JAWABAN
    MOV AL, input_user
    CMP AL, ans15
    JE BENAR_15
    LEA DX, msg_salah
    JMP TAMPIL_FB_15
BENAR_15:
    ADD skor, 100
    LEA DX, msg_benar
TAMPIL_FB_15:
    MOV AH, 09h
    INT 21h
    CALL JEDA

    ; Halaman Penyelesaian Kuis
    CALL CLEAR_SCREEN
    LEA DX, msg_hasil
    MOV AH, 09h
    INT 21h
    
    LEA DX, msg_skor_akhir
    INT 21h
    
    MOV AX, skor
    MOV skor_terakhir, AX
    CALL TAMPIL_ANGKA
    
    LEA DX, peratus
    MOV AH, 09h
    INT 21h
    
    CALL JEDA
    JMP MENU_UTAMA

LIHAT_SKOR:
    CALL CLEAR_SCREEN
    LEA DX, garis
    MOV AH, 09h
    INT 21h
    LEA DX, msg_terakhir
    INT 21h
    
    MOV AX, skor_terakhir
    CALL TAMPIL_ANGKA
    
    LEA DX, peratus
    MOV AH, 09h
    INT 21h
    LEA DX, garis
    INT 21h
    
    CALL JEDA
    JMP MENU_UTAMA

KELUAR_APP:
    MOV AH, 4Ch
    INT 21h
MAIN ENDP


AMBIL_JAWABAN PROC
ULANG_INPUT:
    LEA DX, msg_input
    MOV AH, 09h
    INT 21h
    
    MOV AH, 01h
    INT 21h
    MOV input_user, AL
    
    ; Validasi huruf kecil otomatis dirubah ke kapital
    CMP input_user, 'a'
    JB CEK_UPPER
    CMP input_user, 'z'
    JA CEK_UPPER
    SUB input_user, 32 

CEK_UPPER:
    MOV AL, input_user
    CMP AL, 'A'
    JE OK
    CMP AL, 'B'
    JE OK
    CMP AL, 'C'
    JE OK
    CMP AL, 'D'
    JE OK
    
    LEA DX, pesan_error
    MOV AH, 09h
    INT 21h
    MOV AH, 07h
    INT 21h
    JMP ULANG_INPUT
OK:
    RET
AMBIL_JAWABAN ENDP

CLEAR_SCREEN PROC
    MOV AH, 00h
    MOV AL, 03h 
    INT 10h
    RET
CLEAR_SCREEN ENDP

JEDA PROC
    LEA DX, pemberitahuan
    MOV AH, 09h
    INT 21h
    MOV AH, 07h
    INT 21h
    RET
JEDA ENDP

TAMPIL_ANGKA PROC
    XOR CX, CX
    MOV BX, 10
KONVERSI_LOOP:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE KONVERSI_LOOP
CETAK_LOOP:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP CETAK_LOOP
    RET
TAMPIL_ANGKA ENDP

END MAIN