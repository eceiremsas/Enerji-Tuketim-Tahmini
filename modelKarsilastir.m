function [sonuc, ortalama] = modelKarsilastir(S, F, egitim, satirlar, donem)
%MODELKARSILASTIR R1, R2, M1, M2 ve M3'ü aynı satırlarda karşılaştırır.
%   [sonuc, ortalama] = modelKarsilastir(S, F, egitim, satirlar, donem)
%   Girdi : S        -> onIsle.m çıktısı (saatlik tablo), R2 için
%           F        -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim   -> veriBol.m çıktısı, modeller yalnız buradan öğrenir
%           satirlar -> hatanın ölçüleceği dönem: dogrulama veya test
%           donem    -> dosya adı için: 'dogrulama' veya 'test'
%   Çıktı : sonuc    -> 3 bölge x 5 yöntem = 15 satır, dört hata ölçütü
%           ortalama -> her yöntemin üç bölgedeki ortalama RMSE'si (kW)
%                       sıra: R1, R2, M1, M2, M3
%           results/dogrulama_sonuclari.csv -> sonuc tablosu
%           results/dogrulama_rmse.png      -> RMSE grafiği
%           (donem 'test' ise dosya adları test ile başlar)
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   [sonuc, ortalama] = modelKarsilastir(S, F, egitim, dogrulama, 'dogrulama');
%
%   Model seçimi yalnızca doğrulama sonucuyla yapılır: M1, M2 ve M3 içinden
%   ortalama RMSE'si en küçük olan seçilir. Test dönemi en sonda bir kez ölçülür.
%
%   Yazan: Ece İrem ŞAŞ
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, çok çıktı      Fonksiyonlaar s.10
%   T{ }                     MATLAB_Files s.37
%   table, VariableNames     MATLAB_Files s.35
%   writetable               MATLAB_Files s.35
%   exist                    MATLAB_Files s.7
%   fullfile, mkdir          MATLAB_Files s.8
%   sprintf                  MATLAB_Files s.25
%   figure, exportgraphics   MATLAB_Files s.43
%   bar ile categorical      MATLAB_Files s.43
%   matrisle gruplu bar      MATLAB Graphics Ders Notları s.7
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   zeros                    Matlab_Giris s.33
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31
%   fprintf                  Loops and Conditional Statements s.18
%   mean                     Fonksiyonlaar s.23
%   title, xlabel, ylabel,   Graphss s.9
%   grid, legend             Graphss s.9

if exist('results', 'dir') ~= 7
    mkdir('results');
end

yontem = {'R1'; 'R2'; 'M1'; 'M2'; 'M3'; ...     % 1. bölge
          'R1'; 'R2'; 'M1'; 'M2'; 'M3'; ...     % 2. bölge
          'R1'; 'R2'; 'M1'; 'M2'; 'M3'};        % 3. bölge
olcut = zeros(15, 5);           % bolge, MAE, RMSE, MAPE, R2
hata = zeros(3, 5);             % RMSE: satır = bölge, sütun = yöntem

% 1) HER BÖLGEDE BEŞ YÖNTEM
for b = 1:3
    gercek = F{:, 7+b};
    [R1, R2] = referansTahmin(S, F, b);
    M1 = modelProfil(F, egitim, b);
    M2 = modelDegisim(F, egitim, b);
    M3 = modelSaatlik(F, egitim, b);
    tahmin = [R1, R2, M1, M2, M3];

    for j = 1:5
        [MAE, RMSE, MAPE, Rkare] = ...
            performansHesapla(gercek(satirlar), tahmin(satirlar, j));
        olcut(5*(b-1) + j, :) = [b, MAE, RMSE, MAPE, Rkare];
        hata(b, j) = RMSE;
    end
end

% 2) ÜÇ BÖLGENİN ORTALAMASI
ortalama = zeros(1, 5);
for j = 1:5
    ortalama(j) = mean(hata(:, j));
end

% 3) EKRAN
fprintf('\nRMSE (kW), dönem: %s\n', donem);
fprintf('Bölge          R1       R2       M1       M2       M3\n');
for b = 1:3
    fprintf('%d       %9.1f%9.1f%9.1f%9.1f%9.1f\n', b, hata(b, :));
end
fprintf('Ortalama%9.1f%9.1f%9.1f%9.1f%9.1f\n', ortalama);

% 4) DOSYALAR
sonuc = table(olcut(:,1), yontem, olcut(:,2), olcut(:,3), olcut(:,4), olcut(:,5), ...
    'VariableNames', {'bolge', 'yontem', 'MAE_kW', 'RMSE_kW', 'MAPE_yuzde', 'R2'});
writetable(sonuc, fullfile('results', sprintf('%s_sonuclari.csv', donem)));

figure;
bar(categorical({'1. bölge', '2. bölge', '3. bölge'}), hata);
grid on;
xlabel('Bölge');
ylabel('RMSE (kW)');
title('Yöntemlerin bölgelere göre RMSE değeri');
legend('R1: önceki saat', 'R2: dünkü aynı saat', 'M1: saatlik profil', ...
    'M2: değişim', 'M3: saate göre değişim', 'Location', 'northwest');
exportgraphics(gcf, fullfile('results', sprintf('%s_rmse.png', donem)), 'Resolution', 300);
end
