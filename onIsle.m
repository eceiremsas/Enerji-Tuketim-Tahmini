function [S, rapor] = onIsle(T)
%ONISLE On dakikalık veriyi denetler ve saatlik tabloya çevirir.
%   [S, rapor] = onIsle(T)
%   Girdi : T     -> veriYukle.m çıktısı (on dakikalık kayıtlar)
%   Çıktı : S     -> saatlik ortalamalar, her satır bir saat
%           rapor -> denetimlerin üç bölge için sonuçları
%
%   Örnek:
%   T = veriYukle(fullfile('data', 'raw', 'Tetuan City power consumption.csv'));
%   [S, rapor] = onIsle(T);
%
%   Kural: Aykırı değerler ve ani değişimler sayılır ama silinmez, çünkü
%   gerçek bir olay olabilirler. Eksik saat uydurularak doldurulmaz.
%
%   Yazan: Ece İrem ŞAŞ
%
%   Ders notu dayanakları (sayfa = PDF sayfa sırası):
%   function, iki çıktı      Fonksiyonlaar s.10
%   height, T.sutun, T{ }    MATLAB_Files s.37
%   yeni sütun ekleme        MATLAB_Files s.37
%   groupsummary             MATLAB_Files s.37
%   T.Properties             MATLAB_Files s.37
%   table, VariableNames     MATLAB_Files s.35
%   rmmissing                MATLAB_Files s.38
%   datetime + seconds       MATLAB_Files s.54
%   error                    MATLAB_Files s.12
%   mean, std                Fonksiyonlaar s.23
%   sum ile koşul sayma      Görüntü İşleme s.15 ve s.50
%   abs                      Görüntü İşleme s.17
%   max                      Matlab_Giris s.62
%   zeros                    Matlab_Giris s.33
%   floor                    CEN319_AraSinav_Uygulama s.4
%   if, for, ~=              Loops and Conditional Statements s.13, s.22, s.31

n = height(T);
ad = T.Properties.VariableNames;    % 1: zaman, 2-6: hava, 7-9: bölgeler
zaman = T.zaman;

% 1) SIRA VE TEKRAR: k. kayıt, ilk kayıttan 600*(k-1) saniye sonra olmalı.
%    Atlanan, tekrar eden veya sırası bozuk kayıt burada yakalanır.
sapan = 0;
for k = 1:n
    if zaman(k) ~= zaman(1) + seconds(600*(k-1))
        sapan = sapan + 1;
    end
end
if sapan > 0
    error('%d kayıt beklenen zamanda değil.', sapan);
end

% 2) SAAT NUMARASI: bir saatte 6 kayıt var.
%    İlk 6 kaydın numarası 0, sonraki 6 kaydın 1, ... olur.
sira = (1:n)';
T.saatNo = floor((sira-1)/6);

% 3) EKSİK DEĞER: eksik değerli on dakikalık satırlar silinir ve sayılır.
T = rmmissing(T);
m = height(T);
eksik = n - m;

% 4) TÜKETİM DENETİMLERİ: üç bölge için ayrı ayrı sayılır.
gecersiz = zeros(1, 3);     % sıfır veya eksi tüketim
aykiri = zeros(1, 3);       % ortalamadan 3 standart sapmadan uzak
ani = zeros(1, 3);          % bir önceki kayda göre %20'den fazla değişim
enBuyuk = zeros(1, 3);      % 10 dakikadaki en büyük değişim (kW)
for b = 1:3
    x = T{:, 6+b};
    gecersiz(b) = sum(x <= 0);
    aykiri(b) = sum(abs(x - mean(x)) > 3*std(x));
    onceki = x(1:m-1);
    fark = abs(x(2:m) - onceki);
    ani(b) = sum(fark > 0.20*onceki);
    enBuyuk(b) = max(fark);
end

% 5) SAATLİK ORTALAMA: 8 sayısal sütunun her biri için ayrı alınır.
saatSayisi = floor(n/6);
H = zeros(saatSayisi, 8);
for j = 1:8
    G = groupsummary(T, 'saatNo', 'mean', ad{j+1});
    if height(G) ~= saatSayisi
        error('Hiç kaydı kalmayan veya yarım kalan saat var.');
    end
    H(:, j) = G{:, 3};      % G sütunları: saatNo, kayıt sayısı, ortalama
end
S = table(G.saatNo, zaman(1:6:n), H(:,1), H(:,2), H(:,3), H(:,4), ...
    H(:,5), H(:,6), H(:,7), H(:,8), ...
    'VariableNames', {'saatNo', 'zaman', 'sicaklik', 'nem', 'ruzgar', ...
    'genelDifuz', 'difuz', 'bolge1', 'bolge2', 'bolge3'});

% 6) RAPOR: ön işlemeden önce ve sonra kaç kayıt var, ne bulundu?
denetim = {'Önceki kayıt sayısı (10 dakikalık)'; ...
    'Beklenen zamandan sapan kayıt'; ...
    'Eksik değer yüzünden silinen kayıt'; ...
    'Sıfır veya eksi tüketim'; ...
    'Ortalamadan 3 std uzak kayıt'; ...
    '10 dakikada yüzde 20 üstü değişim'; ...
    'En büyük 10 dakikalık değişim (kW)'; ...
    'Sonraki kayıt sayısı (saatlik)'};
bir = [1 1 1];
R = [n*bir; sapan*bir; eksik*bir; gecersiz; aykiri; ani; enBuyuk; height(S)*bir];
rapor = table(denetim, R(:,1), R(:,2), R(:,3), ...
    'VariableNames', {'denetim', 'bolge1', 'bolge2', 'bolge3'});
end
