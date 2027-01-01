function [egitim, dogrulama, test] = veriBol(F)
%VERIBOL Veriyi zaman sırasıyla eğitim, doğrulama ve test olarak böler.
%   [egitim, dogrulama, test] = veriBol(F)
%   Girdi : F         -> ozellikCikar.m çıktısı (eskiden yeniye sıralı)
%   Çıktı : egitim    -> en eski %70 (5.996 saat), ağırlıklar buradan öğrenilir
%           dogrulama -> sonraki %15 (1.285 saat), model burada seçilir
%           test      -> en yeni %15 (1.286 saat), en sonda bir kez kullanılır
%           Üçü de F ile aynı uzunlukta mantıksal (1/0) sütundur.
%
%   Örnek:
%   [egitim, dogrulama, test] = veriBol(F);
%   egitimTablosu = F(egitim, :);
%
%   Neden rastgele bölmüyoruz? Rastgele bölseydik model gelecekten örnek
%   görürdü ve sonuç olduğundan iyi çıkardı.
%
%   Yazan: Zümre UYKUN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, çok çıktı      Fonksiyonlaar s.10
%   height                   MATLAB_Files s.37
%   floor                    CEN319_AraSinav_Uygulama s.4
%   mantıksal indeks         CEN319_AraSinav_Uygulama soru 4
%   &                        Görüntü İşleme s.18

n = height(F);
sira = (1:n)';
sinir1 = floor(0.70*n);         % eğitimin son satırı
sinir2 = floor(0.85*n);         % doğrulamanın son satırı

egitim    = sira <= sinir1;
dogrulama = sira > sinir1 & sira <= sinir2;
test      = sira > sinir2;
end
