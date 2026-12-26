function kontroller(dosya, T, S)
%KONTROLLER Gerçek veri üzerinde temel denetimleri yapar.
%   kontroller(dosya, T, S)
%   Girdi : dosya -> ham CSV dosyasının yolu
%           T     -> veriYukle.m çıktısı (on dakikalık tablo)
%           S     -> onIsle.m çıktısı (saatlik tablo)
%
%   Denetim geçerse ekrana yazar, geçmezse programı hata ile durdurur.
%
%   Örnek:
%   dosya = fullfile('data', 'raw', 'Tetuan City power consumption.csv');
%   T = veriYukle(dosya);
%   S = onIsle(T);
%   kontroller(dosya, T, S);
%
%   Yazan: Ece İrem ŞAŞ (1. ve 2. denetim)
%   3. denetimi Dilruba TAN, 4. denetimi Zümre UYKUN ekleyecek.
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   fopen, error, fclose     MATLAB_Files s.12
%   fgetl, strsplit, ischar  MATLAB_Files s.16
%   while true, break        MATLAB_Files s.16
%   height, width, T.sutun   MATLAB_Files s.37
%   datetime + seconds       MATLAB_Files s.54
%   length                   Matlab_Giris s.60
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31
%   fprintf                  Loops and Conditional Statements s.18

% 1. DENETİM: okunan kayıt ve sütun sayısı kaynaktakiyle aynı mı?
%    Dosya burada veriYukle.m'den farklı bir yolla, satır satır sayılır.
[fid, msg] = fopen(dosya, 'r');
if fid == -1
    error('Dosya açılamadı: %s', msg);
end
baslik = strsplit(fgetl(fid), ',');
sutun = length(baslik);
satir = 0;
while true
    s = fgetl(fid);
    if ~ischar(s), break; end       % dosyanın sonu
    satir = satir + 1;
end
fclose(fid);
if height(T) ~= satir
    error('1. denetim: dosyada %d, tabloda %d kayıt var.', satir, height(T));
end
if width(T) ~= sutun
    error('1. denetim: dosyada %d, tabloda %d sütun var.', sutun, width(T));
end
fprintf('1. denetim geçti: %d kayıt, %d sütun kaynakla aynı.\n', satir, sutun);

% 2. DENETİM: saatlik tabloda tekrar eden veya atlanan saat var mı?
%    Her satır bir öncekinden tam 3600 saniye sonra olmalı.
zaman = S.zaman;
for k = 2:height(S)
    if zaman(k) ~= zaman(k-1) + seconds(3600)
        error('2. denetim: %d. satırda saat tekrar ediyor veya atlanmış.', k);
    end
end
fprintf('2. denetim geçti: %d saat, tekrar ve boşluk yok.\n', height(S));
end
