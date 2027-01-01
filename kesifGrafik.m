function kesifGrafik(F, egitim)
%KESIFGRAFIK Eğitim verisini tanıtan iki grafik çizer ve kaydeder.
%   kesifGrafik(F, egitim)
%   Girdi : F      -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim -> veriBol.m çıktısı, eğitim satırlarında 1 olan sütun
%   Çıktı : results/kesif_saat_ve_gun.png -> saate ve güne göre ortalama tüketim
%           results/kesif_sicaklik.png    -> sıcaklık ve tüketim
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   kesifGrafik(F, egitim);
%
%   Kural: Yalnızca eğitim satırları çizilir. Doğrulama ve test verisine
%   bakarak karar vermemek için bu iki dönem grafiklerde yoktur.
%
%   Yazan: Zümre UYKUN, uyarlayan: Dilruba TAN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   T.sutun, T{ }, satır     MATLAB_Files s.37
%   exist                    MATLAB_Files s.7
%   fullfile, mkdir          MATLAB_Files s.8
%   sprintf                  MATLAB_Files s.25
%   figure, exportgraphics   MATLAB_Files s.43
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   &                        Görüntü İşleme s.18
%   zeros                    Matlab_Giris s.33
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31
%   mean                     Fonksiyonlaar s.23
%   plot, legend, title,     Graphss s.9
%   xlabel, ylabel, grid     Graphss s.9
%   subplot, scatter         Graphss s.16, s.18
%   LineWidth                Graphss s.11
%   gca ile eksen ayarı      Graphss s.14
%   bar                      MATLAB Graphics Ders Notları s.6
%   Tek istisna theme: slaytlarda yoktur. MATLAB koyu temadaysa kaydedilen
%   grafik okunmaz; enerjiGUI.m'deki gibi yalnızca açık tema için kullanılır.

if exist('results', 'dir') ~= 7
    mkdir('results');
end

E = F(egitim, :);               % yalnızca eğitim satırları
saat = E.saat;
gun = E.gun;
haftaSonu = E.haftaSonu;
sicaklik = E.sicaklik;
gunler = {'Paz', 'Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt'};

% 1) SAAT VE GÜN: üst sırada saatlik, alt sırada günlük ortalamalar.
figure('Color', 'w', 'Position', [50 50 1200 650]);
for b = 1:3
    y = E{:, 7+b} / 1000;       % kW yerine bin kW
    ici = zeros(1, 24);
    sonu = zeros(1, 24);
    for s = 0:23
        ici(s+1)  = mean(y(saat == s & haftaSonu == 0));
        sonu(s+1) = mean(y(saat == s & haftaSonu == 1));
    end
    gunluk = zeros(1, 7);
    for g = 0:6
        gunluk(g+1) = mean(y(gun == g));
    end

    subplot(2, 3, b);
    plot(0:23, ici, 'b-', 0:23, sonu, 'r--', 'LineWidth', 2);
    grid on;
    xlabel('Saat');
    ylabel('Ortalama tüketim (bin kW)');
    title(sprintf('Bölge %d: günün saatleri', b));
    legend('Hafta içi', 'Hafta sonu', 'Location', 'northwest');

    subplot(2, 3, b+3);
    bar(1:7, gunluk);
    grid on;
    set(gca, 'XTickLabel', gunler);
    xlabel('Gün');
    ylabel('Ortalama tüketim (bin kW)');
    title(sprintf('Bölge %d: haftanın günleri', b));
end
acikTema(gcf);
exportgraphics(gcf, fullfile('results', 'kesif_saat_ve_gun.png'));

% 2) SICAKLIK: her nokta bir saattir.
figure('Color', 'w', 'Position', [80 80 1200 400]);
for b = 1:3
    subplot(1, 3, b);
    scatter(sicaklik, E{:, 7+b} / 1000, 6, 'b');
    grid on;
    xlabel('Sıcaklık (°C)');
    ylabel('Tüketim (bin kW)');
    title(sprintf('Bölge %d: sıcaklık ve tüketim', b));
end
acikTema(gcf);
exportgraphics(gcf, fullfile('results', 'kesif_sicaklik.png'));
end

function acikTema(f)
% MATLAB koyu temadaysa grafiği açık temaya çevirir.
try
    theme(f, 'light');
catch
    % R2025a'dan eski sürümlerde theme komutu yok, sorun değil.
end
end
