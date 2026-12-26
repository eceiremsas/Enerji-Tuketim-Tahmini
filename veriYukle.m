function T = veriYukle(dosya)
%VERIYUKLE Tetouan CSV dosyasını okur ve tablo olarak döndürür.
%   T = veriYukle(dosya)
%   Girdi : dosya -> CSV dosyasının yolu (metin)
%   Çıktı : T     -> 9 sütunlu tablo, her satır on dakikalık bir ölçüm
%
%   Örnek:
%   T = veriYukle(fullfile('data', 'raw', 'Tetuan City power consumption.csv'));
%
%   Bu fonksiyon yalnızca okur. Eksik, tekrar ve aykırı değer denetimleri
%   onIsle.m dosyasındadır.
%
%   Yazan: Ece İrem ŞAŞ
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   fopen, error, fclose     MATLAB_Files s.12
%   textscan, C{1}           MATLAB_Files s.29
%   sscanf                   MATLAB_Files s.16, sabit metinle s.57
%   tarih{k}                 MATLAB_Files s.16
%   datetime                 MATLAB_Files s.54
%   table, VariableNames     MATLAB_Files s.35
%   length                   Matlab_Giris s.60
%   if                       Loops and Conditional Statements s.13
%   for                      Loops and Conditional Statements s.22
%   ~=                       Loops and Conditional Statements s.31

% 1) Dosyayı aç. Dosya yoksa fopen -1 döndürür ve program durur.
[fid, msg] = fopen(dosya, 'r');
if fid == -1
    error('Dosya açılamadı: %s', msg);
end

% 2) Başlık satırını atla, virgülle ayrılmış 9 sütunu oku.
%    İlk sütun tarih olduğu için metin (%s), diğer 8 sütun sayıdır (%f).
C = textscan(fid, '%s %f %f %f %f %f %f %f %f', ...
             'Delimiter', ',', 'HeaderLines', 1);
fclose(fid);

% 3) Bütün sütunlar aynı uzunlukta mı? Değilse dosya eksik okunmuştur.
tarih = C{1};
n = length(tarih);
for j = 2:9
    if length(C{j}) ~= n
        error('%d. sütun eksik okundu.', j);
    end
end

% 4) Tarih metnini zamana çevir.
%    Dosyadaki sıra ay/gün/yıl saat:dakika biçimindedir (12/30/2017 23:50).
%    datetime ise yıl, ay, gün, saat, dakika, saniye sırasını ister.
%    Döngü sondan başa gider: zaman dizisi ilk adımda tam boyuta ulaşır,
%    her adımda yeniden büyütülmez. 1:n ile aynı sonucu verir, daha hızlıdır.
for k = n:-1:1
    v = sscanf(tarih{k}, '%d/%d/%d %d:%d');
    zaman(k, 1) = datetime(v(3), v(1), v(2), v(4), v(5), 0);
end

% 5) Sütunları anlaşılır adlarla tabloya koy.
%    Sıcaklık, nem, rüzgâr, iki difüz ışınım değeri ve üç bölgenin tüketimi (kW).
T = table(zaman, C{2}, C{3}, C{4}, C{5}, C{6}, C{7}, C{8}, C{9}, ...
    'VariableNames', {'zaman', 'sicaklik', 'nem', 'ruzgar', ...
    'genelDifuz', 'difuz', 'bolge1', 'bolge2', 'bolge3'});
end
