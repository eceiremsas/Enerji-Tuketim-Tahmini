function [MAE, RMSE, MAPE, R2] = performansHesapla(gercek, tahmin)
%PERFORMANSHESAPLA Gerçek ve tahmin değerlerinden dört hata ölçütünü hesaplar.
%   [MAE, RMSE, MAPE, R2] = performansHesapla(gercek, tahmin)
%   Girdi : gercek, tahmin -> aynı uzunlukta iki vektör (kW)
%   Çıktı : MAE  -> ortalama kaç kW yanıldığımız
%           RMSE -> büyük hataları daha ağır cezalandıran ölçüt (kW),
%                   model seçme ölçütümüz
%           MAPE -> ortalama yüzde hata
%           R2   -> tüketimdeki değişimin ne kadarının açıklandığı
%
%   Örnek (elle hesaplanan sonuç: 6,667 / 8,165 / 5,714 / 0,750):
%   [MAE, RMSE, MAPE, R2] = performansHesapla([100 120 140], [110 120 130])
%
%   Yazan: Zümre UYKUN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, çok çıktı      Fonksiyonlaar s.10
%   (:)                      Görüntü İşleme s.13
%   length                   Matlab_Giris s.60
%   error                    MATLAB_Files s.12
%   mean                     Fonksiyonlaar s.23
%   abs                      Görüntü İşleme s.17
%   sqrt                     Loops and Conditional Statements s.16
%   sum                      Matlab_Giris s.46
%   .^ ve ./                 CEN319_AraSinav_Uygulama s.2
%   if, ~=                   Loops and Conditional Statements s.13, s.31

gercek = gercek(:);                       % ikisi de sütun vektörü olsun
tahmin = tahmin(:);

if length(gercek) ~= length(tahmin)
    error('Gerçek ve tahmin aynı uzunlukta olmalı.');
end

hata = gercek - tahmin;

MAE  = mean(abs(hata));
RMSE = sqrt(mean(hata.^2));
MAPE = 100 * mean(abs(hata) ./ abs(gercek));
R2   = 1 - sum(hata.^2) / sum((gercek - mean(gercek)).^2);
end
