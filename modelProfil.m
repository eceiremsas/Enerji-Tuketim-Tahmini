function tahmin = modelProfil(F, egitim, bolge)
%MODELPROFIL M1: aynı gün türü ve saatin eğitim ortalamasını tahmin olarak verir.
%   tahmin = modelProfil(F, egitim, bolge)
%   Girdi : F      -> ozellikCikar.m çıktısı (özellik tablosu)
%           egitim -> veriBol.m çıktısı, eğitim satırlarında 1 olan sütun
%           bolge  -> bölge numarası: 1, 2 veya 3
%   Çıktı : tahmin -> F ile aynı uzunlukta tahmin sütunu (kW)
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   tahmin = modelProfil(F, egitim, 1);
%
%   Nasıl çalışır? Hafta içi/sonu (2) x saat (24) = 48 grup vardır. Her grubun
%   ortalaması yalnızca eğitim satırlarından alınır, sonra o gruptaki bütün
%   satırlara tahmin olarak yazılır.
%   Model son saatlerin tüketimini ve havayı bilmez.
%
%   Yazan: Zümre UYKUN, uyarlayan: Dilruba TAN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function                 Fonksiyonlaar s.5
%   height, T.sutun, T{ }    MATLAB_Files s.37
%   zeros                    Matlab_Giris s.33
%   for                      Loops and Conditional Statements s.22
%   iç içe for               Görüntü İşleme s.34, CEN319_AraSinav_Uygulama s.6
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   &                        Görüntü İşleme s.18
%   mean                     Fonksiyonlaar s.23

gercek = F{:, 7+bolge};         % hedef saatin tüketimi
saat = F.saat;
haftaSonu = F.haftaSonu;
tahmin = zeros(height(F), 1);

for g = 0:1                     % 0 = hafta içi, 1 = hafta sonu
    for s = 0:23
        grup = haftaSonu == g & saat == s;              % gruptaki bütün satırlar
        tahmin(grup) = mean(gercek(grup & egitim));     % ortalama yalnız eğitimden
    end
end
end
