function [tahmin, w1, w2] = modelDegisim(F, egitim, bolge)
%MODELDEGISIM M2: önceki saate, dünkü ve geçen haftaki artışın bir payını ekler.
%   [tahmin, w1, w2] = modelDegisim(F, egitim, bolge)
%   Girdi : F      -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim -> veriBol.m çıktısı, eğitim satırlarında 1 olan sütun
%           bolge  -> bölge numarası: 1, 2 veya 3
%   Çıktı : tahmin -> F ile aynı uzunlukta tahmin sütunu (kW)
%           w1     -> dünkü artışın ağırlığı (0-1)
%           w2     -> geçen haftaki artışın ağırlığı (0-1)
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   [tahmin, w1, w2] = modelDegisim(F, egitim, 1);
%
%   Formül: tahmin = önceki saat + w1*(dünkü artış) + w2*(geçen haftaki artış)
%   Artış, aynı saatte tüketimin bir önceki saate göre kaç kW değiştiğidir.
%
%   Ağırlıklar nasıl bulunuyor? İkisi de 0, 0.05, 0.10, ..., 1 değerlerini alır.
%   21 x 21 = 441 çiftin hepsi denenir, eğitim RMSE'si en küçük olan seçilir.
%   Doğrulama ve test satırları ağırlık seçiminde kullanılmaz.
%
%   Yazan: Ece İrem ŞAŞ
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, çok çıktı      Fonksiyonlaar s.10
%   T{ }                     MATLAB_Files s.37
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   for, artış miktarı       Loops and Conditional Statements s.22
%   iç içe for               Görüntü İşleme s.34, CEN319_AraSinav_Uygulama s.6
%   if                       Loops and Conditional Statements s.13
%   <                        Görüntü İşleme s.18
%   [~, x] (çıktı atlama)    Görüntü İşleme s.40

gercek     = F{:, 7+bolge};     % hedef saatin tüketimi
onceki     = F{:, 13+bolge};    % bir saat önceki tüketim
dunArtis   = F{:, 16+bolge};    % dün aynı saatteki artış
haftaArtis = F{:, 19+bolge};    % geçen hafta aynı saatteki artış

% 1) YALNIZCA EĞİTİM SATIRLARI: ağırlıklar buradan öğrenilir.
yE = gercek(egitim);
oE = onceki(egitim);
dE = dunArtis(egitim);
hE = haftaArtis(egitim);

% 2) BAŞLANGIÇ: iki ağırlık da 0 iken tahmin, önceki saatin kendisidir (R1).
w1 = 0;
w2 = 0;
[~, enKucuk] = performansHesapla(yE, oE);

% 3) ARAMA: her çifti dene, RMSE'si daha küçük olanı sakla.
for a = 0:0.05:1
    for b = 0:0.05:1
        [~, RMSE] = performansHesapla(yE, oE + a*dE + b*hE);
        if RMSE < enKucuk
            enKucuk = RMSE;
            w1 = a;
            w2 = b;
        end
    end
end

% 4) TAHMİN: bulunan ağırlıklarla bütün satırlar hesaplanır.
tahmin = onceki + w1*dunArtis + w2*haftaArtis;
end
