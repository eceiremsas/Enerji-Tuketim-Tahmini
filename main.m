% MAIN Tetouan şehrinde saatlik elektrik tüketiminin tahmini
%   Bütün projeyi baştan sona çalıştırır. MATLAB'da proje klasöründeyken
%   komut penceresine main yazın. Tablo ve grafikler results/ klasörüne yazılır.
%
%   TEST KURALI: Test verisi model seçildikten sonra bir kez ölçülür. Bu yüzden
%   aşağıdaki testCalistir 0'dır ve test bölümü atlanır. Testi yapacak kişi
%   (Zümre, Z12) 1 yapıp çalıştırır. Sonuca bakıp model veya ağırlık değiştirilmez.
%
%   Yazan: Ece İrem ŞAŞ
%   Akış taslağı: Zümre UYKUN
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   clear, close all, clc    Görüntü İşleme s.49
%   fonksiyon dosyalarını    Fonksiyonlaar s.9
%   aynı klasörden çağırma
%   exist                    MATLAB_Files s.7
%   fullfile, mkdir          MATLAB_Files s.8
%   writetable               MATLAB_Files s.35
%   T.sutun, T{ }, height    MATLAB_Files s.37
%   if, elseif, else, for    Loops and Conditional Statements s.13, s.22
%   ~=                       Loops and Conditional Statements s.31
%   fprintf, disp            Loops and Conditional Statements s.18
%   [m, i] = min(A)          Matlab_Giris s.66
%   [~, x] (çıktı atlama)    Görüntü İşleme s.40
%   sum                      Matlab_Giris s.46

clear; close all; clc;

testCalistir = 0;               % 0: test atlanır, 1: test ölçülür (yalnız Z12)

if exist('results', 'dir') ~= 7
    mkdir('results');
end

%% 1) VERİ: oku, denetle, saatlik tabloya çevir
dosya = fullfile('data', 'raw', 'Tetuan City power consumption.csv');
T = veriYukle(dosya);
[S, rapor] = onIsle(T);
writetable(rapor, fullfile('results', 'on_isleme_raporu.csv'));
fprintf('1) Veri: %d kayıt okundu, %d saat oluştu.\n', height(T), height(S));

%% 2) ÖZELLİKLER VE BÖLME: %70 eğitim, %15 doğrulama, %15 test
F = ozellikCikar(S);
[egitim, dogrulama, test] = veriBol(F);
fprintf('2) Bölme: %d eğitim, %d doğrulama, %d test saati.\n', ...
    sum(egitim), sum(dogrulama), sum(test));

%% 3) DÖRT DENETİM: biri bile geçmezse program burada durur
fprintf('3) Denetimler:\n');
kontroller(dosya, T, S, F, egitim, dogrulama, test);

%% 4) KEŞİF: yalnızca eğitim verisinin grafikleri
kesifGrafik(F, egitim);
fprintf('4) Keşif grafikleri kaydedildi.\n');

%% 5) ÖZELLİKLERİN KATKISI: doğrulama verisinde
fprintf('5) Özelliklerin katkısı (RMSE, kW):\n');
katki = ozellikKatkisi(F, egitim, dogrulama);
disp(katki);

%% 6) MODEL SEÇİMİ: ortalama doğrulama RMSE'si en küçük olan model
fprintf('6) Model seçimi:\n');
[~, ortalama] = modelKarsilastir(S, F, egitim, dogrulama, 'dogrulama');
adlar = {'M1', 'M2', 'M3'};
[~, secilen] = min(ortalama(3:5));      % ilk iki sütun R1 ve R2'dir
fprintf('Seçilen model: %s\n', adlar{secilen});

%% 7) TEST: seçilen modelin sonucu ve hata analizi
if testCalistir == 1
    fprintf('\n7) Test:\n');
    sonuc = modelKarsilastir(S, F, egitim, test, 'test');

    for b = 1:3
        % Tabloda her bölgenin 5 satırı var: R1, R2, M1, M2, M3
        ilk = 5*(b-1);
        modelRMSE = sonuc.RMSE_kW(ilk + 2 + secilen);
        referansRMSE = min(sonuc.RMSE_kW(ilk+1 : ilk+2));
        fprintf('\nBölge %d: %s %.1f kW, iyi referans %.1f kW. ', ...
            b, adlar{secilen}, modelRMSE, referansRMSE);
        if modelRMSE < referansRMSE
            fprintf('Başarı ölçütü sağlandı.\n');
        else
            fprintf('Başarı ölçütü sağlanmadı.\n');
        end

        if secilen == 1
            tahmin = modelProfil(F, egitim, b);
        elseif secilen == 2
            tahmin = modelDegisim(F, egitim, b);
        else
            tahmin = modelSaatlik(F, egitim, b);
        end
        hataAnalizi(F, egitim, test, tahmin, b);
    end
else
    fprintf('\n7) Test atlandı (testCalistir = 0).\n');
end

fprintf('\nBitti. Tablo ve grafikler results klasöründe.\n');
