function hataAnalizi(F, egitim, satirlar, tahmin, bolge)
%HATAANALIZI Bir modelin seçilen dönemde nerede yanıldığını gösterir.
%   hataAnalizi(F, egitim, satirlar, tahmin, bolge)
%   Girdi : F        -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim   -> veriBol.m çıktısı, tüketim düzeyi sınırları için
%           satirlar -> incelenecek dönem: dogrulama veya test
%           tahmin   -> F ile aynı uzunlukta tahmin sütunu (kW)
%           bolge    -> bölge numarası: 1, 2 veya 3
%   Çıktı : ekrana saat, gün türü, tüketim düzeyi ve en kötü 10 tahmin yazılır
%           results/hata_bolge1.png      -> dört grafik
%           results/en_kotu10_bolge1.csv -> en kötü 10 tahmin
%           (dosya adındaki sayı bölge numarasıdır)
%
%   Örnek:
%   tahmin = modelDegisim(F, egitim, 1);
%   hataAnalizi(F, egitim, dogrulama, tahmin, 1);
%
%   Hata = gerçek - tahmin. Artı ise model az, eksi ise fazla tahmin etmiştir.
%
%   Yazan: Zümre UYKUN, uyarlayan: Dilruba TAN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   T.sutun, T{ }, height    MATLAB_Files s.37
%   sortrows, satır seçme    MATLAB_Files s.37
%   table, VariableNames     MATLAB_Files s.35
%   writetable               MATLAB_Files s.34
%   exist                    MATLAB_Files s.7
%   fullfile, mkdir          MATLAB_Files s.8
%   sprintf                  MATLAB_Files s.25
%   figure, exportgraphics   MATLAB_Files s.43
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   floor                    CEN319_AraSinav_Uygulama s.4
%   ./                       CEN319_AraSinav_Uygulama s.2
%   >                        Görüntü İşleme s.18
%   abs                      Görüntü İşleme s.17
%   zeros                    Matlab_Giris s.33
%   sum                      Matlab_Giris s.46
%   length                   Matlab_Giris s.60
%   max, min, sort           Matlab_Giris s.66
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31
%   fprintf, disp            Loops and Conditional Statements s.18
%   mean                     Fonksiyonlaar s.23
%   plot, legend, title,     Graphss s.9
%   xlabel, ylabel, grid     Graphss s.9
%   LineWidth                Graphss s.11
%   gca ile eksen ayarı      Graphss s.14
%   subplot                  Graphss s.16
%   histogram, bar           MATLAB Graphics Ders Notları s.3, s.6
%   Tek istisna theme: slaytlarda yoktur. MATLAB koyu temadaysa kaydedilen
%   grafik okunmaz; enerjiGUI.m'deki gibi yalnızca açık tema için kullanılır.

if exist('results', 'dir') ~= 7
    mkdir('results');
end

tuketim = F{:, 7+bolge};
gercek = tuketim(satirlar);
tahmin = tahmin(satirlar);
saat = F.saat(satirlar);
haftaSonu = F.haftaSonu(satirlar);
zaman = F.zaman(satirlar);
hata = gercek - tahmin;
mutlak = abs(hata);
yuzde = 100 * mutlak ./ gercek;

% 1) SAAT: günün her saati için ortalama hata
saatHata = zeros(24, 1);
for s = 0:23
    saatHata(s+1) = mean(mutlak(saat == s));
end
[enBuyuk, k] = max(saatHata);
[enKucuk, m] = min(saatHata);
fprintf('\nBölge %d hata analizi, %d saat\n', bolge, length(hata));
fprintf('  En zor saat   : %02d:00, ortalama hata %.0f kW\n', k-1, enBuyuk);
fprintf('  En kolay saat : %02d:00, ortalama hata %.0f kW\n', m-1, enKucuk);

% 2) GÜN TÜRÜ: hafta içi ve hafta sonu yüzde hatası
fprintf('  Hafta içi  MAPE: %%%.2f\n', mean(yuzde(haftaSonu == 0)));
fprintf('  Hafta sonu MAPE: %%%.2f\n', mean(yuzde(haftaSonu == 1)));

% 3) TÜKETİM DÜZEYİ: eğitim verisi üç eşit parçaya bölünür, sınırlar oradan gelir.
sirali = sort(tuketim(egitim));
n = length(sirali);
alt = sirali(floor(n/3));
ust = sirali(floor(2*n/3));
duzeyAdi = {'Düşük', 'Orta', 'Yüksek'};
duzey = zeros(length(gercek), 1);
duzey(gercek > alt) = 1;
duzey(gercek > ust) = 2;
for d = 0:2
    adet = sum(duzey == d);
    if adet > 0
        fprintf('  %s tüketim: %d saat, MAPE %%%.2f\n', ...
            duzeyAdi{d+1}, adet, mean(yuzde(duzey == d)));
    else
        fprintf('  %s tüketim: bu dönemde yok\n', duzeyAdi{d+1});
    end
end

% 4) EN KÖTÜ 10 TAHMİN: mutlak hataya göre büyükten küçüğe sıralanır.
E = table(zaman, gercek, tahmin, hata, mutlak, ...
    'VariableNames', {'zaman', 'gercek', 'tahmin', 'hata', 'mutlakHata'});
E = sortrows(E, 'mutlakHata', 'descend');
E = E(1:10, :);
fprintf('  En kötü 10 tahmin (kW):\n');
disp(E);
writetable(E, fullfile('results', sprintf('en_kotu10_bolge%d.csv', bolge)));

% 5) PARETO: saatler hatası büyükten küçüğe dizilir, payları toplanır.
P = table((0:23)', saatHata, 'VariableNames', {'saat', 'hata'});
P = sortrows(P, 'hata', 'descend');
pay = zeros(24, 1);
for i = 1:24
    pay(i) = 100 * sum(P.hata(1:i)) / sum(P.hata);
end
saatSayisi = sum(pay < 80) + 1;     % hatanın %80'ine ulaşan saat sayısı

% 6) GRAFİKLER
figure('Color', 'w', 'Position', [100 100 1200 700]);

subplot(2, 2, 1);
h = 1:168;                          % bir hafta = 7 x 24 saat
plot(h, gercek(h)/1000, 'k-', h, tahmin(h)/1000, 'b--', 'LineWidth', 1.5);
grid on;
xlabel('Dönemin ilk haftası (saat)');
ylabel('Tüketim (bin kW)');
title(sprintf('Bölge %d: gerçek ve tahmin', bolge));
legend('Gerçek', 'Tahmin', 'Location', 'southeast');

subplot(2, 2, 2);
histogram(hata, 40);
grid on;
xlabel('Hata = gerçek - tahmin (kW)');
ylabel('Saat sayısı');
title('Hataların dağılımı');

subplot(2, 2, 3);
bar(0:23, saatHata);
grid on;
xlabel('Saat');
ylabel('Ortalama hata (kW)');
title('Hangi saatte daha çok yanılıyor?');

subplot(2, 2, 4);
plot(1:24, pay, 'b-o', [1 24], [80 80], 'r--', 'LineWidth', 1.5);
grid on;
set(gca, 'XTick', 1:24, 'XTickLabel', P.saat);
xlabel('Saat (hatası büyükten küçüğe)');
ylabel('Toplam hatadaki pay (%)');
title(sprintf('Pareto: hatanın %%80''i %d saatten geliyor', saatSayisi));

acikTema(gcf);
exportgraphics(gcf, fullfile('results', sprintf('hata_bolge%d.png', bolge)));
end

function acikTema(f)
% MATLAB koyu temadaysa grafiği açık temaya çevirir.
try
    theme(f, 'light');
catch
    % R2025a'dan eski sürümlerde theme komutu yok, sorun değil.
end
end
