function [tahmin, w1, w2] = modelSaatlik(F, egitim, bolge)
%MODELSAATLIK M3: M2 ile aynı fikir, ağırlıklar günün 24 saati için ayrı seçilir.
%   [tahmin, w1, w2] = modelSaatlik(F, egitim, bolge)
%   Girdi : F      -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim -> veriBol.m çıktısı, eğitim satırlarında 1 olan sütun
%           bolge  -> bölge numarası: 1, 2 veya 3
%   Çıktı : tahmin -> F ile aynı uzunlukta tahmin sütunu (kW)
%           w1     -> dünkü artışın 24 ağırlığı (0-1)
%           w2     -> geçen haftaki artışın 24 ağırlığı (0-1)
%                     1. satır saat 00:00, 24. satır saat 23:00 içindir.
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   [tahmin, w1, w2] = modelSaatlik(F, egitim, 1);
%
%   Formül: tahmin = önceki saat + w1(saat)*(dünkü artış) + w2(saat)*(geçen haftaki artış)
%
%   M2'den farkı: M2 bütün gün aynı iki ağırlığı kullanır. Burada M2'deki arama
%   her saat için yalnızca o saatin eğitim satırlarıyla yinelenir:
%   24 saat x 441 çift = 10.584 deneme. Doğrulama ve test satırları ağırlık
%   seçiminde kullanılmaz.
%
%   Yazan: Zümre UYKUN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, çok çıktı      Fonksiyonlaar s.10
%   height, T.sutun, T{ }    MATLAB_Files s.37
%   zeros                    Matlab_Giris s.33
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   &                        Görüntü İşleme s.18
%   for                      Loops and Conditional Statements s.22
%   iç içe for               Görüntü İşleme s.34, CEN319_AraSinav_Uygulama s.6
%   if                       Loops and Conditional Statements s.13
%   <                        Görüntü İşleme s.18
%   [~, x] (çıktı atlama)    Görüntü İşleme s.40

gercek     = F{:, 7+bolge};     % hedef saatin tüketimi
onceki     = F{:, 13+bolge};    % bir saat önceki tüketim
dunArtis   = F{:, 16+bolge};    % dün aynı saatteki artış
haftaArtis = F{:, 19+bolge};    % geçen hafta aynı saatteki artış
saat       = F.saat;

% Başlangıçta bütün ağırlıklar 0: tahmin, önceki saatin kendisidir (R1).
w1 = zeros(24, 1);
w2 = zeros(24, 1);
tahmin = zeros(height(F), 1);

for s = 0:23
    % 1) YALNIZCA BU SAATİN EĞİTİM SATIRLARI
    sec = egitim & saat == s;
    yE = gercek(sec);
    oE = onceki(sec);
    dE = dunArtis(sec);
    hE = haftaArtis(sec);

    % 2) ARAMA: M2'deki döngünün aynısı. MATLAB'da indeks 1'den başladığı
    %    için s saatinin ağırlığı s+1. satıra yazılır.
    [~, enKucuk] = performansHesapla(yE, oE);
    for a = 0:0.05:1
        for b = 0:0.05:1
            [~, RMSE] = performansHesapla(yE, oE + a*dE + b*hE);
            if RMSE < enKucuk
                enKucuk = RMSE;
                w1(s+1) = a;
                w2(s+1) = b;
            end
        end
    end

    % 3) TAHMİN: bu saatin ağırlıkları, o saatteki bütün satırlara uygulanır.
    grup = saat == s;
    tahmin(grup) = onceki(grup) + w1(s+1)*dunArtis(grup) + w2(s+1)*haftaArtis(grup);
end
end
