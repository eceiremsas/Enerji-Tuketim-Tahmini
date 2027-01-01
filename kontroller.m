function kontroller(dosya, T, S, F, egitim, dogrulama, test)
%KONTROLLER Gerçek veri üzerinde temel denetimleri yapar.
%   kontroller(dosya, T, S, F, egitim, dogrulama, test)
%   Girdi : dosya -> ham CSV dosyasının yolu
%           T     -> veriYukle.m çıktısı (on dakikalık tablo)
%           S     -> onIsle.m çıktısı (saatlik tablo)
%           F     -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim, dogrulama, test -> veriBol.m çıktıları
%
%   Denetim geçerse ekrana yazar, geçmezse programı hata ile durdurur.
%
%   Örnek:
%   dosya = fullfile('data', 'raw', 'Tetuan City power consumption.csv');
%   T = veriYukle(dosya);
%   S = onIsle(T);
%   F = ozellikCikar(S);
%   [egitim, dogrulama, test] = veriBol(F);
%   kontroller(dosya, T, S, F, egitim, dogrulama, test);
%
%   Yazan: Ece İrem ŞAŞ (1. ve 2. denetim)
%          Dilruba TAN (3. denetim)
%          Zümre UYKUN (4. denetim)
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   fopen, error, fclose     MATLAB_Files s.12
%   fgetl, strsplit, ischar  MATLAB_Files s.16
%   while true, break        MATLAB_Files s.16
%   height, width, T.sutun   MATLAB_Files s.37
%   T{ }                     MATLAB_Files s.37
%   datetime + seconds       MATLAB_Files s.54
%   length                   Matlab_Giris s.60
%   max, min                 Matlab_Giris s.62-63
%   sum ile koşul sayma      Görüntü İşleme s.15 ve s.50
%   dizi indeksleme          CEN319_AraSinav_Uygulama s.2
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

% 3. DENETİM: özellik tablosunda her kayıt beklenen zamanda mı,
%    geçmiş değerler doğru saate mi bakıyor?
%    a) Kullanılmayan ilk 169 saat dışında hiçbir satır eksik olmamalı.
if height(F) ~= height(S) - 169
    error('3. denetim: %d satır bekleniyordu, %d satır var.', ...
        height(S) - 169, height(F));
end

%    b) Özelliklerin baktığı satır, saat olarak gerçekten o kadar geride mi?
%       i, hedef saatin S tablosundaki satırıdır. adim = 0 hedef saatin kendisidir.
i = F.saatNo + 1;
adimlar = [0 1 24 25 168 169];
for k = 1:length(adimlar)
    adim = adimlar(k);
    sapan = sum(zaman(i-adim) + seconds(3600*adim) ~= F.zaman);
    if sapan > 0
        error('3. denetim: %d satırda %d saat öncesi yanlış.', sapan, adim);
    end
end

%    c) Tablodaki özellik değerleri o saatlerden mi alınmış?
%       F sütunları: 14-16 önceki saat, 17-19 dünkü artış, 20-22 geçen haftaki artış.
for b = 1:3
    y = S{:, 7+b};              % 8, 9 ve 10. sütunlar: bolge1, bolge2, bolge3
    hatali = sum(F{:, 13+b} ~= y(i-1));
    hatali = hatali + sum(F{:, 16+b} ~= y(i-24) - y(i-25));
    hatali = hatali + sum(F{:, 19+b} ~= y(i-168) - y(i-169));
    if hatali > 0
        error('3. denetim: %d. bölgede %d geçmiş değer yanlış.', b, hatali);
    end
end
sicaklik = S.sicaklik;
hatali = sum(F.sicaklikFark ~= sicaklik(i-1) - sicaklik(i-25));
if hatali > 0
    error('3. denetim: %d satırda sıcaklık farkı yanlış.', hatali);
end
fprintf('3. denetim geçti: %d kayıt beklenen zamanda, geçmiş değerler doğru saatten.\n', height(F));

% 4. DENETİM: bölmeler zaman sırasında mı?
%    a) F tablosunun satırları sıralı mı? Saat numarası her satırda tam 1 artmalı.
saatNo = F.saatNo;
for k = 2:height(F)
    if saatNo(k) ~= saatNo(k-1) + 1
        error('4. denetim: %d. satırın yeri değişmiş veya saat atlanmış.', k);
    end
end

%    b) Her satır yalnızca bir bölmede mi?
hatali = sum(egitim + dogrulama + test ~= 1);
if hatali > 0
    error('4. denetim: %d satır hiçbir bölmede değil veya birden fazla bölmede.', hatali);
end

%    c) Eğitim doğrulamadan, doğrulama testten önce mi bitiyor?
if max(saatNo(egitim)) >= min(saatNo(dogrulama))
    error('4. denetim: eğitimin son saati doğrulamadan önce değil.');
end
if max(saatNo(dogrulama)) >= min(saatNo(test))
    error('4. denetim: doğrulamanın son saati testten önce değil.');
end
fprintf('4. denetim geçti: %d eğitim, %d doğrulama, %d test satırı zaman sırasında.\n', ...
    sum(egitim), sum(dogrulama), sum(test));
end
