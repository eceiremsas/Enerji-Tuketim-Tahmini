function katki = ozellikKatkisi(F, egitim, dogrulama)
%OZELLIKKATKISI M2'nin her özelliği tahmine ne kadar katkı veriyor?
%   katki = ozellikKatkisi(F, egitim, dogrulama)
%   Girdi : F         -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim    -> veriBol.m çıktısı, ağırlıklar buradan öğrenilir
%           dogrulama -> veriBol.m çıktısı, RMSE burada ölçülür
%   Çıktı : katki     -> her bölge için 4 denemenin ağırlıkları ve RMSE'si
%           results/ozellik_katkisi.csv -> aynı tablo
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   katki = ozellikKatkisi(F, egitim, dogrulama)
%
%   Dört deneme:
%   1) M2           : iki ağırlık da aranır
%   2) w1 = 0       : dünkü artış çıkarılır, w2 yeniden aranır
%   3) w2 = 0       : geçen haftaki artış çıkarılır, w1 yeniden aranır
%   4) M2 + sıcaklık: sıcaklık farkı üçüncü ağırlıkla (w3) eklenir
%   RMSE ne kadar artarsa, çıkarılan özelliğin katkısı o kadar büyüktür.
%
%   w3'ün birimi kW/°C olduğu için 0-1 arasında değil, -100 ile 100 arasında
%   10'ar 10'ar aranır. Dördüncü deneme bu yüzden biraz sürebilir.
%   Test verisi kullanılmaz.
%
%   Yazan: Dilruba TAN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   T.sutun, T{ }            MATLAB_Files s.37
%   table, VariableNames     MATLAB_Files s.35
%   writetable               MATLAB_Files s.34
%   exist                    MATLAB_Files s.7
%   fullfile, mkdir          MATLAB_Files s.8
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   zeros                    Matlab_Giris s.33
%   { ; } hücre dizisi       MATLAB_Files s.35
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31
%   iç içe for               Görüntü İşleme s.34, CEN319_AraSinav_Uygulama s.6
%   [~, x] (çıktı atlama)    Görüntü İşleme s.40

if exist('results', 'dir') ~= 7
    mkdir('results');
end

agirlik = 0:0.05:1;             % modelDegisim.m ile aynı değerler
deneme = {'M2'; 'w1 = 0'; 'w2 = 0'; 'M2 + sicaklik'; ...    % 1. bölge
          'M2'; 'w1 = 0'; 'w2 = 0'; 'M2 + sicaklik'; ...    % 2. bölge
          'M2'; 'w1 = 0'; 'w2 = 0'; 'M2 + sicaklik'};       % 3. bölge
R = zeros(12, 5);               % bolge, w1, w2, w3, RMSE

for bolge = 1:3
    gercek = F{:, 7+bolge};
    X = [F{:, 13+bolge}, F{:, 16+bolge}, F{:, 19+bolge}, F.sicaklikFark];
    for d = 1:4
        W1 = agirlik;
        W2 = agirlik;
        W3 = 0;
        if d == 2, W1 = 0; end
        if d == 3, W2 = 0; end
        if d == 4, W3 = -100:10:100; end

        [w1, w2, w3] = agirlikAra(gercek(egitim), X(egitim, :), W1, W2, W3);
        tahmin = X(:,1) + w1*X(:,2) + w2*X(:,3) + w3*X(:,4);
        [~, RMSE] = performansHesapla(gercek(dogrulama), tahmin(dogrulama));

        k = 4*(bolge-1) + d;
        R(k, :) = [bolge, w1, w2, w3, RMSE];
    end
end

katki = table(R(:,1), deneme, R(:,2), R(:,3), R(:,4), R(:,5), ...
    'VariableNames', {'bolge', 'deneme', 'w1', 'w2', 'w3', 'dogrulamaRMSE'});
writetable(katki, fullfile('results', 'ozellik_katkisi.csv'));
end

function [w1, w2, w3] = agirlikAra(y, X, W1, W2, W3)
% Verilen değerlerin hepsini dener, eğitim RMSE'si en küçük olanı seçer.
w1 = 0;
w2 = 0;
w3 = 0;
[~, enKucuk] = performansHesapla(y, X(:,1));
for c = W3
    for a = W1
        for b = W2
            [~, RMSE] = performansHesapla(y, X(:,1) + a*X(:,2) + b*X(:,3) + c*X(:,4));
            if RMSE < enKucuk
                enKucuk = RMSE;
                w1 = a;
                w2 = b;
                w3 = c;
            end
        end
    end
end
end
