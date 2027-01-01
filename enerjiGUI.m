function enerjiGUI()
%ENERJIGUI Bölge, yöntem ve hafta seçip gerçek ile tahmini gösteren arayüz.
%   enerjiGUI
%
%   Veriyi bu depodaki fonksiyonlarla okur, tahminleri hesaplar ve çizer.
%   main.m'nin çalıştırılmış olması gerekmez. Açılması biraz sürebilir.
%
%   Yöntem listesi kendiliğinden tamamlanır: modelProfil.m, modelDegisim.m ve
%   modelSaatlik.m klasörde varsa listeye girer, yoksa yalnızca R1 ve R2 görünür.
%
%   Kural (test verisi bir kez kullanılır): Arayüz doğrulama dönemini gösterir.
%   Test dönemi ancak test sonucu results/test_sonuclari.csv dosyasına
%   yazıldıktan sonra seçeneklere eklenir.
%
%   Yazan: Zümre UYKUN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   fullfile                 MATLAB_Files s.8
%   exist                    MATLAB_Files s.7
%   sprintf                  MATLAB_Files s.25
%   exportgraphics, figure   MATLAB_Files s.43
%   T.sutun, T{ }, height    MATLAB_Files s.37
%   floor                    CEN319_AraSinav_Uygulama s.4
%   if, for                  Loops and Conditional Statements s.13, s.22
%   plot, grid, title        Graphss s.9
%   bar                      MATLAB Graphics Ders Notları s.6
%   Arayüz komutları (uicontrol, axes, set, get) ders slaytlarında yoktur.
%   Duyurudaki isteğe bağlı arayüz bonusu için yalnızca bu dosyada kullanılır.

v = hazirla();

f = figure('WindowStyle', 'normal', 'Color', 'w', 'Position', [100 100 1050 620], ...
    'Name', 'Fas Enerji Tüketim Tahmini', 'NumberTitle', 'off');
acikTema(f);

etiket(f, 'Bölge', 0.92);
k.bolge = acilir(f, {'Bölge 1', 'Bölge 2', 'Bölge 3'}, 1, 0.87, 'bolge');
etiket(f, 'Yöntem', 0.81);
k.yontem = acilir(f, v.adlar, length(v.adlar), 0.76, 'yontem');
etiket(f, 'Dönem', 0.70);
k.donem = acilir(f, v.donemAdi, 1, 0.65, 'donem');
etiket(f, 'Hafta', 0.59);
k.hafta = acilir(f, v.haftalar{1}, 1, 0.54, 'hafta');

k.sonuc = uicontrol(f, 'Style', 'text', 'Tag', 'sonuc', 'Units', 'normalized', ...
    'Position', [0.03 0.23 0.22 0.28], 'FontSize', 11, ...
    'HorizontalAlignment', 'left', 'BackgroundColor', 'w', 'ForegroundColor', 'k');
k.kaydet = uicontrol(f, 'Style', 'pushbutton', 'String', 'Grafiği kaydet', 'Tag', 'kaydet', ...
    'Units', 'normalized', 'Position', [0.03 0.14 0.22 0.07], 'FontSize', 11);
k.durum = uicontrol(f, 'Style', 'text', 'String', '', 'Tag', 'durum', 'Units', 'normalized', ...
    'Position', [0.03 0.03 0.22 0.09], 'FontSize', 10, ...
    'HorizontalAlignment', 'left', 'BackgroundColor', 'w', 'ForegroundColor', 'k');
k.ust = axes('Parent', f, 'Position', [0.34 0.48 0.62 0.44]);
k.alt = axes('Parent', f, 'Position', [0.34 0.09 0.62 0.26]);

set(k.bolge,  'Callback', @(kaynak, olay) guncelle(k, v));
set(k.yontem, 'Callback', @(kaynak, olay) guncelle(k, v));
set(k.donem,  'Callback', @(kaynak, olay) donemDegisti(k, v));
set(k.hafta,  'Callback', @(kaynak, olay) guncelle(k, v));
set(k.kaydet, 'Callback', @(kaynak, olay) kaydet(k, v));
guncelle(k, v);
end

function v = hazirla()
% Veriyi okur, böler ve üç bölge için bütün yöntemlerin tahminini hesaplar.
fprintf('Arayüz hazırlanıyor, biraz bekleyin...\n');
T = veriYukle(fullfile('data', 'raw', 'Tetuan City power consumption.csv'));
S = onIsle(T);
F = ozellikCikar(S);
[egitim, dogrulama, test] = veriBol(F);

v.adlar = {'R1 Önceki saat', 'R2 Dünkü saat'};
m1 = exist('modelProfil', 'file') == 2;
m2 = exist('modelDegisim', 'file') == 2;
m3 = exist('modelSaatlik', 'file') == 2;
if m1, v.adlar{end+1} = 'M1 Ortalama profil'; end
if m2, v.adlar{end+1} = 'M2 Değişim modeli'; end
if m3, v.adlar{end+1} = 'M3 Saate göre değişim'; end

for b = 1:3
    [R1, R2] = referansTahmin(S, F, b);
    P = [R1, R2];
    if m1, P = [P, modelProfil(F, egitim, b)]; end
    if m2, P = [P, modelDegisim(F, egitim, b)]; end
    if m3, P = [P, modelSaatlik(F, egitim, b)]; end
    v.gercek{b} = F{:, 7+b};
    v.tahmin{b} = P;            % her sütun bir yöntem
end
v.saat = F.saat;
v.gun = F.gun;

% Test satırları, test sonucu kaydedilmeden arayüze hiç alınmaz.
sira = (1:height(F))';
v.donemAdi = {'Doğrulama'};
v.satirlar = {sira(dogrulama)};
if exist(fullfile('results', 'test_sonuclari.csv'), 'file') == 2
    v.donemAdi{2} = 'Test';
    v.satirlar{2} = sira(test);
end

% Hafta listesi: bir hafta 7 x 24 = 168 saat
for d = 1:length(v.donemAdi)
    satir = v.satirlar{d};
    liste = {};
    for h = 1:floor(length(satir)/168)
        ilk = F.zaman(satir((h-1)*168 + 1));
        liste{h} = sprintf('%d. hafta (%s)', h, datestr(ilk, 'dd.mm.yyyy'));
    end
    v.haftalar{d} = liste;
end
fprintf('Arayüz hazır.\n');
end

function donemDegisti(k, v)
% Dönem değişince hafta listesi o döneme göre yenilenir.
set(k.hafta, 'Value', 1);
set(k.hafta, 'String', v.haftalar{get(k.donem, 'Value')});
guncelle(k, v);
end

function guncelle(k, v)
% Seçime göre grafikleri ve yazıyı yeniler.
b = get(k.bolge, 'Value');
y = get(k.yontem, 'Value');
d = get(k.donem, 'Value');
h = get(k.hafta, 'Value');
[gercek, tahmin] = ciz(k.ust, k.alt, v, b, y, d, h);

satir = v.satirlar{d};
[~, RMSE, MAPE] = performansHesapla(v.gercek{b}(satir), v.tahmin{b}(satir, y));
[~, haftaRMSE, haftaMAPE] = performansHesapla(gercek, tahmin);
yazi = {['Bütün dönem: ' v.donemAdi{d}], ...
        sprintf('RMSE: %.0f kW', RMSE), ...
        sprintf('Yüzde hata: %%%.2f', MAPE), ...
        ' ', ...
        'Seçilen hafta', ...
        sprintf('RMSE: %.0f kW', haftaRMSE), ...
        sprintf('Yüzde hata: %%%.2f', haftaMAPE)};
set(k.sonuc, 'String', yazi);
set(k.durum, 'String', '');
end

function [gercek, tahmin] = ciz(ust, alt, v, b, y, d, h)
% Üstte bir haftanın gerçek ve tahmini, altta saatlik hatası.
gunler = {'Paz', 'Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt'};
i = v.satirlar{d}((h-1)*168 + (1:168));
gercek = v.gercek{b}(i);
tahmin = v.tahmin{b}(i, y);
x = 1:168;
isaret = x(v.saat(i) == 0);                 % her günün 00:00'ı
ad = gunler(v.gun(i(isaret)) + 1);

plot(ust, x, gercek/1000, 'k-', x, tahmin/1000, 'b--', 'LineWidth', 1.5);
grid(ust, 'on');
set(ust, 'XLim', [1 168], 'XTick', isaret, 'XTickLabel', ad);
ylabel(ust, 'bin kW');
title(ust, sprintf('Bölge %d, %s', b, v.adlar{y}));
legend(ust, {'Gerçek', 'Tahmin'}, 'Location', 'southeast');

bar(alt, x, gercek - tahmin, 1);
grid(alt, 'on');
set(alt, 'XLim', [1 168], 'XTick', isaret, 'XTickLabel', ad);
ylabel(alt, 'kW');
title(alt, 'Hata = gerçek - tahmin');
end

function kaydet(k, v)
% Aynı grafiği temiz bir pencerede çizip PNG olarak kaydeder.
b = get(k.bolge, 'Value');
y = get(k.yontem, 'Value');
d = get(k.donem, 'Value');
h = get(k.hafta, 'Value');
g = figure('WindowStyle', 'normal', 'Color', 'w', 'Position', [150 150 900 600]);
acikTema(g);
ust = axes('Parent', g, 'Position', [0.10 0.50 0.85 0.42]);
alt = axes('Parent', g, 'Position', [0.10 0.09 0.85 0.28]);
ciz(ust, alt, v, b, y, d, h);
dosya = sprintf('gui_b%d_y%d_d%d_h%d.png', b, y, d, h);
exportgraphics(g, fullfile('results', dosya));
close(g);
set(k.durum, 'String', {'results klasörüne kaydedildi:', dosya});
end

function acikTema(f)
% MATLAB koyu temadaysa pencereyi açık temaya çevirir.
try
    theme(f, 'light');
catch
    % R2025a'dan eski sürümlerde theme komutu yok, sorun değil.
end
end

function etiket(f, yazi, y)
uicontrol(f, 'Style', 'text', 'String', yazi, 'Units', 'normalized', ...
    'Position', [0.03 y 0.22 0.04], 'FontSize', 11, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left', 'BackgroundColor', 'w', 'ForegroundColor', 'k');
end

function u = acilir(f, liste, deger, y, ad)
u = uicontrol(f, 'Style', 'popupmenu', 'String', liste, 'Value', deger, 'Tag', ad, ...
    'Units', 'normalized', 'Position', [0.03 y 0.22 0.05], 'FontSize', 11);
end
