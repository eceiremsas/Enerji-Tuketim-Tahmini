function [R1, R2] = referansTahmin(S, F, bolge)
%REFERANSTAHMIN Hiç öğrenmeyen iki basit tahmini üretir.
%   [R1, R2] = referansTahmin(S, F, bolge)
%   Girdi : S     -> onIsle.m çıktısı (saatlik tablo)
%           F     -> ozellikCikar.m çıktısı (özellik tablosu)
%           bolge -> bölge numarası: 1, 2 veya 3
%   Çıktı : R1    -> tahmin = bir saat önceki tüketim
%           R2    -> tahmin = dün aynı saatteki tüketim
%                    İkisi de F ile aynı uzunlukta sütundur (8.567 satır).
%
%   Örnek:
%   [R1, R2] = referansTahmin(S, F, 1);
%
%   Bir modelin işe yaradığını söylemek için bu ikisini geçmesi gerekir.
%
%   Yazan: Zümre UYKUN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, iki çıktı      Fonksiyonlaar s.10
%   T.sutun, T{ }            MATLAB_Files s.37
%   dizi indeksleme          CEN319_AraSinav_Uygulama s.2

% R1: önceki saatin tüketimi F tablosunda hazır (onceki1, onceki2, onceki3).
R1 = F{:, 13+bolge};

% R2: hedef saatin S tablosundaki satırı saatNo + 1'dir, çünkü saatNo 0'dan
%     başlar. Dünkü aynı saat bu satırdan 24 satır öncedir.
y = S{:, 7+bolge};              % 8, 9 ve 10. sütunlar: bolge1, bolge2, bolge3
i = F.saatNo + 1;
R2 = y(i-24);
end
