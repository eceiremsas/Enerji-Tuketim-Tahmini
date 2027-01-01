function kesifGrafik(F, egitim)
%KESIFGRAFIK Eğitim verisini tanıtan grafikleri her bölge için çizer ve kaydeder.
%   kesifGrafik(F, egitim)
%   Girdi : F      -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim -> veriBol.m çıktısı, eğitim satırlarında 1 olan sütun
%   Çıktı : results/kesif_bolge1.png, kesif_bolge2.png, kesif_bolge3.png
%           Her birinde üç grafik var: günün saatleri, haftanın günleri, sıcaklık
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   kesifGrafik(F, egitim);
%
%   Kural: Yalnızca eğitim satırları çizilir. Doğrulama ve test verisine
%   bakarak karar vermemek için bu iki dönem grafiklerde yoktur.
%   MATLAB koyu temadaysa grafikler de koyu kaydedilir; rapor için açık tema seçin.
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
%   bar ile categorical      MATLAB_Files s.43
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   &                        Görüntü İşleme s.18
%   zeros                    Matlab_Giris s.33
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31
%   mean                     Fonksiyonlaar s.23
%   plot, legend, title,     Graphss s.9
%   xlabel, ylabel, grid     Graphss s.9
%   subplot, scatter         Graphss s.16, s.18
%   nokta işareti '.'        Graphss s.8
%   LineWidth                Graphss s.11
%   axis                     Graphss s.33
%   max                      Matlab_Giris s.66

if exist('results', 'dir') ~= 7
    mkdir('results');
end

E = F(egitim, :);               % yalnızca eğitim satırları
saat = E.saat;
gun = E.gun;
haftaSonu = E.haftaSonu;

% Çubuklar ada göre sıralandığı için günlerin başında sıra numarası var.
gunler = categorical({'1 Paz', '2 Pzt', '3 Sal', '4 Çar', '5 Per', '6 Cum', '7 Cmt'});

for b = 1:3
    y = E{:, 7+b} / 1000;       % kW yerine bin kW

    % 1) ORTALAMALAR: saate göre (hafta içi ve sonu ayrı) ve güne göre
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

    figure;

    % 2) GÜNÜN SAATLERİ: üstte açıklama kutusuna yer kalsın diye eksen uzatılır.
    subplot(2, 1, 1);
    plot(0:23, ici, 'b-', 0:23, sonu, 'r--', 'LineWidth', 2);
    axis([0 23 0 1.8*max(ici)]);
    grid on;
    xlabel('Saat');
    ylabel('Ortalama (bin kW)');
    title(sprintf('Bölge %d: günün saatleri', b));
    legend('Hafta içi', 'Hafta sonu');

    % 3) HAFTANIN GÜNLERİ
    subplot(2, 2, 3);
    bar(gunler, gunluk);
    grid on;
    xlabel('Gün');
    ylabel('Ortalama (bin kW)');
    title(sprintf('Bölge %d: haftanın günleri', b));

    % 4) SICAKLIK: her nokta bir saattir.
    subplot(2, 2, 4);
    scatter(E.sicaklik, y, '.');
    grid on;
    xlabel('Sıcaklık (°C)');
    ylabel('Tüketim (bin kW)');
    title(sprintf('Bölge %d: sıcaklık', b));

    exportgraphics(gcf, fullfile('results', sprintf('kesif_bolge%d.png', b)), 'Resolution', 300);
end
end
