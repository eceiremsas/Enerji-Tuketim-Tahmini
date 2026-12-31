function F = ozellikCikar(S)
%OZELLIKCIKAR Saatlik tabloya takvim, geçmiş tüketim ve sıcaklık özelliklerini ekler.
%   F = ozellikCikar(S)
%   Girdi : S -> onIsle.m çıktısı (saatlik tablo, 8.736 satır)
%   Çıktı : F -> S'nin sütunları ve yeni özellikler (8.567 satır)
%
%   Yeni sütunlar (sondaki 1, 2, 3 bölge numarasıdır):
%   saat                 hedef saat, 0-23
%   gun                  haftanın günü, 0 = Pazar ... 6 = Cumartesi
%   haftaSonu            Cumartesi veya Pazar ise 1, değilse 0
%   onceki1, 2, 3        bir saat önceki tüketim (kW)
%   dunArtis1, 2, 3      dün aynı saatteki artış (kW)
%   haftaArtis1, 2, 3    geçen hafta aynı saatteki artış (kW)
%   sicaklikFark         bir önceki saatin sıcaklığı - ondan 24 saat önceki sıcaklık
%
%   Örnek:
%   T = veriYukle(fullfile('data', 'raw', 'Tetuan City power consumption.csv'));
%   S = onIsle(T);
%   F = ozellikCikar(S);
%
%   Kural (geleceği görme yasağı): Yeni özellikler yalnızca geçmiş saatlerden
%   ve takvimden hesaplanır. F içindeki sicaklik, nem, ruzgar, genelDifuz ve
%   difuz hedef saatin kendi ölçümüdür; modele girdi olarak verilmez.
%   gun sütunu da modele girmez, keşif ve hata analizi içindir.
%
%   Yazan: Dilruba TAN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   height, T.sutun, T{ }    MATLAB_Files s.37
%   satır seçme, yeni sütun  MATLAB_Files s.37
%   error                    MATLAB_Files s.12
%   mod                      Loops and Conditional Statements s.31
%   floor                    CEN319_AraSinav_Uygulama s.4
%   dizi indeksleme          CEN319_AraSinav_Uygulama s.2
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   zeros                    Matlab_Giris s.33
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31

n = height(S);
saatNo = S.saatNo;

% 1) BOŞLUK KURALI: k. satırın saat numarası k-1 olmalı.
%    Saat atlanmışsa "24 satır önce" artık "24 saat önce" olmaz.
for k = 1:n
    if saatNo(k) ~= k-1
        error('%d. satırda saat atlanmış veya tekrar ediyor.', k);
    end
end

% 2) KULLANILACAK SATIRLAR: geçen haftaki artış 169 saat geriye bakar.
%    İlk 169 saatin geçmişi yetmez, bu yüzden 170. saatten başlanır.
if n < 170
    error('En az 170 saat gerekli, tabloda %d saat var.', n);
end
i = (170:n)';
m = n - 169;
F = S(i, :);

% 3) TAKVİM: ilk kayıt 1 Ocak 2017 Pazar 00:00 olduğu için 0. gün Pazar'dır.
gun = mod(floor(saatNo(i)/24), 7);
haftaSonu = zeros(m, 1);
haftaSonu(gun == 0) = 1;        % Pazar
haftaSonu(gun == 6) = 1;        % Cumartesi
F.saat = mod(saatNo(i), 24);
F.gun = gun;
F.haftaSonu = haftaSonu;

% 4) GEÇMİŞ TÜKETİM: her bölge kendi geçmişinden hesaplanır.
%    Artış, bir saatin tüketimi eksi ondan bir önceki saatin tüketimidir.
onceki = zeros(m, 3);
dunArtis = zeros(m, 3);
haftaArtis = zeros(m, 3);
for b = 1:3
    y = S{:, 7+b};              % 8, 9 ve 10. sütunlar: bolge1, bolge2, bolge3
    onceki(:, b) = y(i-1);
    dunArtis(:, b) = y(i-24) - y(i-25);
    haftaArtis(:, b) = y(i-168) - y(i-169);
end
F.onceki1 = onceki(:, 1);
F.onceki2 = onceki(:, 2);
F.onceki3 = onceki(:, 3);
F.dunArtis1 = dunArtis(:, 1);
F.dunArtis2 = dunArtis(:, 2);
F.dunArtis3 = dunArtis(:, 3);
F.haftaArtis1 = haftaArtis(:, 1);
F.haftaArtis2 = haftaArtis(:, 2);
F.haftaArtis3 = haftaArtis(:, 3);

% 5) SICAKLIK FARKI: hedef saatin sıcaklığı tahmin anında bilinmez.
%    Bu yüzden bir önceki saat, dünkü aynı saatle (24 saat öncesi) karşılaştırılır.
sicaklik = S.sicaklik;
F.sicaklikFark = sicaklik(i-1) - sicaklik(i-25);
end
