cek_fakta(X, [X|_]). 
cek_fakta(X, [_|T]) :- cek_fakta(X, T).
% - X ditemukan → TRUE
% - List habis → FALSE

% LEVEL 1: PENENTUAN TRACK/PEMINATAN (RULES)

track(komputasi, State) :- cek_fakta(suka_coding(y), State).
% Jika dalam State terdapat fakta suka_coding(y)
% Maka user masuk track komputasi

track(elins, State) :- cek_fakta(suka_hardware(y), State).
% Jika suka hardware → track elins

track(skj, State) :- cek_fakta(suka_jaringan(y), State).
% Jika suka jaringan → track SKJ

track(sc, State) :- cek_fakta(suka_data_ai(y), State).
% Jika suka AI/data → track SC (Smart Computing)


% LEVEL 2 & 3: PENGECEKAN PRASYARAT (RULES)

% --- SEMESTER 2 ---
rekomendasi('MIE21-1203 | Algoritma dan Struktur Data (3 SKS)', State) :-
    track(komputasi, State),
    cek_fakta(semester(2), State).
% Jika track komputasi DAN semester 2 → rekomendasi ASD

rekomendasi('MIE21-1307 | Mikrokontroler (3 SKS)', State) :-
    track(elins, State),
    cek_fakta(semester(2), State).
% Jika track elins DAN semester 2 → Mikrokontroler


% --- SEMESTER 3 ---
rekomendasi('MIE21-2319 | Robotika (3 SKS)', State) :-
    track(elins, State),
    cek_fakta(semester(3), State).
% Elins semester 3 → Robotika

rekomendasi('MIE21-2317 | Teknologi Proteksi Kekayaan Intelektual (3 SKS)', State) :-
    track(elins, State),
    cek_fakta(semester(3), State).
% Elins semester 3 → HKI

rekomendasi('MIE21-2613 | Arsitektur Berkinerja Tinggi (3 SKS)', State) :-
    track(skj, State),
    cek_fakta(semester(3), State).
% SKJ semester 3 → Arsitektur


% --- SEMESTER 4 ---
rekomendasi('MIE21-2406 | Biosistem (3 SKS)', State) :-
    track(sc, State),
    cek_fakta(semester(4), State).
% SC semester 4 → Biosistem


% --- SEMESTER 5 ---
rekomendasi('MIE21-2402 | Pembelajaran Mesin (3 SKS)', State) :-
    track(sc, State),
    cek_fakta(semester(5), State).
% SC semester 5 → Machine Learning


% --- SEMESTER 6 (TRACK SC / AI) ---
rekomendasi('MIE21-3401 | Deep Learning (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(sc, State),
    cek_fakta(semester(6), State),
    cek_fakta(lulus_ml(y), State).
% SC semester 6 + sudah lulus ML → boleh ambil Deep Learning

rekomendasi('MIE21-2405 | Pengenalan Pola (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(sc, State),
    cek_fakta(semester(6), State),
    cek_fakta(lulus_ml(y), State).
% SC semester 6 + lulus ML → boleh ambil Pengenalan Pola

rekomendasi('[DITOLAK] Deep Learning / Pengenalan Pola: Anda harus lulus Pembelajaran Mesin dulu.', State) :-
    track(sc, State),
    cek_fakta(semester(6), State),
    cek_fakta(lulus_ml(t), State).
% Jika belum lulus ML → ditolak


% --- SEMESTER 6 (TRACK SKJ) ---
rekomendasi('MIE21-3602 | Keamanan Sistem dan Siber (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(skj, State),
    cek_fakta(semester(6), State).
% SKJ semester 6 → Keamanan Siber

rekomendasi('MIE21-2611 | Telekomunikasi Generasi Lanjut (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(skj, State),
    cek_fakta(semester(6), State).

rekomendasi('MIE21-3513 | Pemrograman Jaringan dan Piranti Bergerak (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(skj, State),
    cek_fakta(semester(6), State).

rekomendasi('MIE21-3603 | Lingkungan Cerdas (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(skj, State),
    cek_fakta(semester(6), State),
    cek_fakta(lulus_jarkom(y), State).
% Butuh lulus Jaringan Komputer

rekomendasi('MIE21-3604 | Pengantar Blockchain (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(skj, State),
    cek_fakta(semester(6), State),
    cek_fakta(lulus_jarkom(y), State).

rekomendasi('MIE21-2608 | Kapita Selekta SKJ (Research Trends) (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(skj, State),
    cek_fakta(semester(6), State),
    cek_fakta(status_sks(y), State).
% Butuh SKS > 50


% --- SEMESTER 6 (TRACK ELINS) ---
rekomendasi('MIE21-3316 | Computer Vision (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(elins, State),
    cek_fakta(semester(6), State),
    cek_fakta(lulus_pcd(y), State).
% Harus lulus Pengolahan Citra Digital

rekomendasi('MIE21-3317 | Kapita Selekta Lab Elins (3 SKS) | Status: BISA DIAMBIL', State) :-
    track(elins, State),
    cek_fakta(semester(6), State),
    cek_fakta(status_sks(y), State).

% INTERFACE WAWANCARA DINAMIS (CHATBOT)

tanya_syarat_6(6, Ai, Jar, Hw,
    [status_sks(Sks), lulus_ml(LulusML), lulus_jarkom(LulusJarkom), lulus_pcd(LulusPCD)]) :-

    write('--- TAHAP 2: PENGECEKAN PRASYARAT TINGKAT AKHIR ---'), nl,

    write('[UMUM] -> Apakah total SKS > 50? (y/t.): '), read(Sks),
    % Input umum semua track

    (Ai == y ->
        write('[SC] -> Lulus Machine Learning? (y/t.): '), read(LulusML)
    ;
        LulusML = t
    ),
    % Jika tidak ambil SC → tidak perlu cek ML

    (Jar == y ->
        write('[SKJ] -> Lulus Jaringan Komputer? (y/t.): '), read(LulusJarkom)
    ;
        LulusJarkom = t
    ),

    (Hw == y ->
        write('[Elins] -> Lulus Pengolahan Citra Digital? (y/t.): '), read(LulusPCD)
    ;
        LulusPCD = t
    ),

    !.
% Cut: hentikan backtracking

tanya_syarat_6(_, _, _, _, []).
% Jika bukan semester 6 → tidak ada syarat tambahan

% MENAMPILKAN HASIL

tampilkan_rekomendasi(State) :-
    rekomendasi(Matkul, State),
    write('=> '), write(Matkul), nl,
    fail.
% fail digunakan untuk memaksa Prolog mencari SEMUA solusi

tampilkan_rekomendasi(_).
% Base case untuk menghentikan loop



% MAIN PROGRAM

mulai :-
    write('========================================================='), nl,
    write('   SISTEM PAKAR KRS ELINS UGM (PURE PROLOG VERSION)'), nl,
    write('========================================================='), nl, nl,

    write('Semester berapa?: '), read(Sem), nl,

    write('--- TAHAP 1: MINAT ---'), nl,
    write('1. Suka coding? (y/t.): '), read(Cod),
    write('2. Suka hardware? (y/t.): '), read(Hw),
    write('3. Suka jaringan? (y/t.): '), read(Jar),
    write('4. Suka AI/Data? (y/t.): '), read(Ai), nl,

    tanya_syarat_6(Sem, Ai, Jar, Hw, SyaratState),
    % Ambil syarat tambahan jika semester 6

    State = [semester(Sem), suka_coding(Cod), suka_hardware(Hw),
             suka_jaringan(Jar), suka_data_ai(Ai) | SyaratState],
    % Gabungkan semua fakta ke dalam State (working memory)

    nl, write('--- HASIL ---'), nl,

    tampilkan_rekomendasi(State),
    % Jalankan inference engine

    nl, write('Selesai.').