# Yapılacaklar

Proje 5 Ocak'ta biter. 6-7 Ocak teslim ve bireysel çalışma, 8 Ocak sunum.

## Nasıl kullanılır?

1. Kendi bölümünde işin **Durum** satırına bak. BEKLE yazıyorsa başlama; kimi beklediğin yazar.
2. Bitirdiğin işi tikle: bu dosyayı GitHub'da aç, kalem simgesine bas, işin başındaki `[ ]` işaretini `[x]` yap ve **Commit changes** de.
3. Yalnızca kendi bölümündeki işleri tikle. Yapılmayan iş açık kalır.
4. Durum satırı tik atınca kendiliğinden değişmez, sonraki güncellemede yenilenir. Emin olmak için **Önce** satırındaki işlerin tikli olup olmadığına bak.

## Şu an sıra kimde?

| Kişi | Biten | Şu an başlayabileceği işler |
|---|---|---|
| Ece | 0 / 25 | **E1** GitHub deposunu aç, Dilruba ve Zümre'yi davet et<br>**E2** Planı (Sürüm 8) oku ve onayla<br>**EB1** Çalış: textscan (Dosya s.29), sscanf (s.16), datetime (s.54)<br>**EB2** Çalış: iç içe for ve if (Döngü s.12-22) |
| Dilruba | 0 / 25 | **D1** Planı (Sürüm 8) oku ve onayla<br>**D2** Sunum saatini tablodan seç<br>**DB1** Çalış: mantıksal indeks (Uyg soru 4), mod (Döngü s.31)<br>**DB2** Çalış: plot, subplot, scatter (Grafik s.9-18), bar, histogram (Çubuk s.3-7) |
| Zümre | 0 / 25 | **Z1** Planı (Sürüm 8) oku ve onayla<br>**ZB1** Çalış: fonksiyon yazma (Fonksiyonlar s.4-9), mean, std (Fonk s.23)<br>**ZB2** Çalış: iç içe for ve if (Döngü s.12-22) |

## Ece

### Proje işleri: Ece

- [ ] **E1** · 26 Aralık · GitHub deposunu aç, Dilruba ve Zümre'yi davet et
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** İki davet gitti (Plan Bölüm 9)
  - **Bunu bekleyen:** Ece E3
- [ ] **E2** · 26 Aralık · Planı (Sürüm 8) oku ve onayla
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Gruba "onay" yazıldı
  - **Bunu bekleyen:** Ece E4, Zümre Z3
- [ ] **E3** · 26 Aralık · data/raw klasörünü ve CSV dosyasını depoya koy (ders slaytlarını yükleme)
  - **Durum:** ⛔ BEKLE, önce: Ece E1 (GitHub deposu)
  - **Önce:** Ece E1
  - **Bitti sayılması için:** Dosya GitHub'da görünüyor
  - **Bunu bekleyen:** Dilruba D3, Zümre Z2, Ece E4
- [ ] **E4** · 27 Aralık · veriYukle.m: CSV'yi oku, tarihleri çevir
  - **Durum:** ⛔ BEKLE, önce: Ece E3 (veri dosyası depoda); Ece E2 (plan onayı); Dilruba D1 (plan onayı); Zümre Z1 (plan onayı)
  - **Önce:** Ece E3, Ece E2, Dilruba D1, Zümre Z1
  - **Bitti sayılması için:** 52.416 satır, 9 sütun
  - **Bunu bekleyen:** Zümre Z4, Ece E5
- [ ] **E5** · 28 Aralık · onIsle.m: beş denetim ve saatlik tablo
  - **Durum:** ⛔ BEKLE, önce: Ece E4 (veriYukle.m); Zümre Z4 (veriYukle.m incelemesi)
  - **Önce:** Ece E4, Zümre Z4
  - **Bitti sayılması için:** 8.736 satır; öncesi/sonrası sayıları kayıtlı
  - **Bunu bekleyen:** Zümre Z5, Dilruba D5, Ece E7
- [ ] **E6** · 28 Aralık - 29 Aralık · performansHesapla.m ve referansTahmin.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m); Zümre Z6 (referansTahmin.m)
  - **Önce:** Zümre Z3, Zümre Z6
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Ece E9, Zümre Z9
- [ ] **E7** · 29 Aralık · kontroller.m: 1. ve 2. denetim
  - **Durum:** ⛔ BEKLE, önce: Ece E5 (onIsle.m); Zümre Z5 (onIsle.m incelemesi)
  - **Önce:** Ece E5, Zümre Z5
  - **Bitti sayılması için:** İki denetim hatasız geçiyor
  - **Bunu bekleyen:** Dilruba D7, Zümre Z8
- [ ] **E8** · 29 Aralık - 30 Aralık · ozellikCikar.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Dilruba D5 (ozellikCikar.m)
  - **Önce:** Dilruba D5
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z7
- [ ] **E9** · 31 Aralık · modelDegisim.m (M2): iki ağırlığı döngüyle ara
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m); Dilruba D6 (veriBol.m incelemesi); Ece E6 (performansHesapla.m ve referansTahmin.m incelemesi)
  - **Önce:** Zümre Z7, Dilruba D6, Ece E6
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si
  - **Bunu bekleyen:** Dilruba D9, Zümre Z10, Dilruba D11, Ece E14
- [ ] **E10** · 1 Ocak · modelSaatlik.m ve kesifGrafik.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Zümre Z10 (modelSaatlik.m); Dilruba D10 (kesifGrafik.m)
  - **Önce:** Zümre Z10, Dilruba D10
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Ece E11
- [ ] **E11** · 1 Ocak · Karşılaştırma tablosu ve model seçimi (yalnız doğrulama)
  - **Durum:** ⛔ BEKLE, önce: Zümre Z9 (R1 ve R2 sonuçları); Zümre Z10 (modelSaatlik.m); Zümre Z11 (modelProfil.m incelemesi); Ece E10 (modelSaatlik.m ve kesifGrafik.m incelemesi)
  - **Önce:** Zümre Z9, Zümre Z10, Zümre Z11, Ece E10
  - **Bitti sayılması için:** Seçilen model ve gerekçesi yazılı
  - **Bunu bekleyen:** Ece E12, Dilruba D12
- [ ] **E12** · 2 Ocak · main.m: bütün adımları sırayla çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E11 (model seçimi); Dilruba D7 (kontroller.m); Zümre Z8 (kontroller.m)
  - **Önce:** Ece E11, Dilruba D7, Zümre Z8
  - **Bitti sayılması için:** Tek komutla hatasız çalışıyor
  - **Bunu bekleyen:** Zümre Z12, Dilruba D15, Zümre Z15
- [ ] **E13** · 3 Ocak · 1. bölgenin yorumu: nerede ve neden hata var?
  - **Durum:** ⛔ BEKLE, önce: Dilruba D13 (hata grafikleri)
  - **Önce:** Dilruba D13
  - **Bitti sayılması için:** Bulgu ve olası neden ayrı yazıldı
  - **Bunu bekleyen:** Ece E15, Dilruba D17
- [ ] **E14** · 2 Ocak - 3 Ocak · Rapor: veri seti, ön işleme, M2
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m)
  - **Önce:** Ece E9
  - **Bitti sayılması için:** Bölümler ortak dosyada
  - **Bunu bekleyen:** Ece E15
- [ ] **E15** · 4 Ocak · Rapor: sonuçlar; her sayıyı kodla karşılaştır
  - **Durum:** ⛔ BEKLE, önce: Ece E14 (rapor: veri seti, ön işleme, M2); Ece E13 (1. bölgenin yorumu); Dilruba D13 (hata grafikleri); Dilruba D11 (özellik katkısı)
  - **Önce:** Ece E14, Ece E13, Dilruba D13, Dilruba D11
  - **Bitti sayılması için:** Bütün sayılar koddan
  - **Bunu bekleyen:** Zümre Z17, Ece E17
- [ ] **E16** · 4 Ocak · Raporun tamamını oku, hataları düzelt
  - **Durum:** ⛔ BEKLE, önce: Zümre Z17 (rapor: özet, sınırlar, sonuç)
  - **Önce:** Zümre Z17
  - **Bitti sayılması için:** Okundu
  - **Bunu bekleyen:** Zümre Z20
- [ ] **E17** · 5 Ocak · Slaytlar: veri seti, ön işleme, M2
  - **Durum:** ⛔ BEKLE, önce: Ece E15 (rapor: sonuçlar)
  - **Önce:** Ece E15
  - **Bitti sayılması için:** 8 dakikalık bölüm
  - **Bunu bekleyen:** Ece E18, Dilruba D20, Zümre Z19
- [ ] **E18** · 5 Ocak · İki prova yap; birinde Zümre'nin bölümünü anlat
  - **Durum:** ⛔ BEKLE, önce: Ece E17 (slaytlar); Dilruba D19 (slaytlar); Zümre Z18 (slaytlar)
  - **Önce:** Ece E17, Dilruba D19, Zümre Z18
  - **Bitti sayılması için:** 30 dakikanın altında
  - **Bunu bekleyen:** Zümre Z20
- [ ] **E19** · 6 Ocak · Teslim paketini son kez kontrol et
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Dosyalar açılıyor, eksik yok
  - **Bunu bekleyen:** Ece E20
- [ ] **E20** · 6 Ocak · Projeyi teslim et
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü); Ece E19 (teslim paketi)
  - **Önce:** Zümre Z20, Ece E19
  - **Bitti sayılması için:** Teslim edildiği ekranda görüldü
  - **Bunu bekleyen:** Ece E21, Dilruba D21, Zümre Z21
- [ ] **E21** · 8 Ocak · Sunum: 8 Ocak, Ofis F-309
  - **Durum:** ⛔ BEKLE, önce: Ece E20 (teslim)
  - **Önce:** Ece E20
  - **Bitti sayılması için:** Sunum yapıldı

### Bireysel çalışma: Ece

- [ ] **EB1** · 27 Aralık - 28 Aralık · Çalış: textscan (Dosya s.29), sscanf (s.16), datetime (s.54)
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Üç satır örneği bakmadan yazdım
- [ ] **EB2** · 29 Aralık - 31 Aralık · Çalış: iç içe for ve if (Döngü s.12-22)
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Ağırlık arama döngüsünü kâğıtta anlattım
- [ ] **EB3** · 6 Ocak - 7 Ocak · Çalış: modelProfil, hataAnalizi, modelSaatlik kodlarını satır satır anlat
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Takılmadan anlattım
- [ ] **EB4** · 7 Ocak · Çalış: MAE, RMSE, MAPE, R² ve olası hoca soruları
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Formülleri bakmadan yazdım

## Dilruba

### Proje işleri: Dilruba

- [ ] **D1** · 26 Aralık · Planı (Sürüm 8) oku ve onayla
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Gruba "onay" yazıldı
  - **Bunu bekleyen:** Ece E4, Zümre Z3
- [ ] **D2** · 26 Aralık · Sunum saatini tablodan seç
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Saat grupta paylaşıldı
- [ ] **D3** · 26 Aralık · Daveti kabul et, depoyu bilgisayarına al, ver ile sürümüne bak
  - **Durum:** ⛔ BEKLE, önce: Ece E3 (veri dosyası depoda)
  - **Önce:** Ece E3
  - **Bitti sayılması için:** Depo açılıyor; MATLAB R2020a veya yenisi
  - **Bunu bekleyen:** Dilruba D4
- [ ] **D4** · 27 Aralık · README.md'yi oku ve kontrol et
  - **Durum:** ⛔ BEKLE, önce: Dilruba D3 (depo kurulumu)
  - **Önce:** Dilruba D3
  - **Bitti sayılması için:** Depoda okunuyor
- [ ] **D5** · 29 Aralık · ozellikCikar.m: saat, hafta sonu, artışlar, sıcaklık farkı
  - **Durum:** ⛔ BEKLE, önce: Ece E5 (onIsle.m); Zümre Z5 (onIsle.m incelemesi)
  - **Önce:** Ece E5, Zümre Z5
  - **Bitti sayılması için:** 8.567 satır
  - **Bunu bekleyen:** Ece E8, Zümre Z7, Dilruba D7
- [ ] **D6** · 30 Aralık · veriBol.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m)
  - **Önce:** Zümre Z7
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Ece E9, Dilruba D8, Zümre Z9, Dilruba D10
- [ ] **D7** · 30 Aralık · kontroller.m: 3. denetim (kayıtlar beklenen zamanda mı)
  - **Durum:** ⛔ BEKLE, önce: Ece E7 (kontroller.m); Dilruba D5 (ozellikCikar.m)
  - **Önce:** Ece E7, Dilruba D5
  - **Bitti sayılması için:** Denetim hatasız geçiyor
  - **Bunu bekleyen:** Ece E12
- [ ] **D8** · 31 Aralık · modelProfil.m (M1): gün türü ve saat ortalaması
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m); Dilruba D6 (veriBol.m incelemesi)
  - **Önce:** Zümre Z7, Dilruba D6
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si
  - **Bunu bekleyen:** Zümre Z11, Dilruba D16
- [ ] **D9** · 31 Aralık · modelDegisim.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m)
  - **Önce:** Ece E9
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z10, Dilruba D11
- [ ] **D10** · 31 Aralık - 1 Ocak · kesifGrafik.m: eğitim verisinin grafikleri
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m); Dilruba D6 (veriBol.m incelemesi)
  - **Önce:** Zümre Z7, Dilruba D6
  - **Bitti sayılması için:** Başlık, eksen adları ve ızgara tam
  - **Bunu bekleyen:** Ece E10, Dilruba D16
- [ ] **D11** · 2 Ocak · Özellik katkısı: w1 = 0, w2 = 0 ve sıcaklık denemesi
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m); Dilruba D9 (modelDegisim.m incelemesi)
  - **Önce:** Ece E9, Dilruba D9
  - **Bitti sayılması için:** Katkı tablosu hazır
  - **Bunu bekleyen:** Zümre Z12, Ece E15
- [ ] **D12** · 2 Ocak · hataAnalizi.m: saat, gün, bölge, düzey, en kötü 10
  - **Durum:** ⛔ BEKLE, önce: Ece E11 (model seçimi)
  - **Önce:** Ece E11
  - **Bitti sayılması için:** Doğrulama verisinde çalışıyor
  - **Bunu bekleyen:** Zümre Z13, Dilruba D13
- [ ] **D13** · 3 Ocak · Test sonucunun hata grafikleri ve Pareto
  - **Durum:** ⛔ BEKLE, önce: Dilruba D12 (hataAnalizi.m); Zümre Z12 (test sonucu); Zümre Z13 (hataAnalizi.m incelemesi)
  - **Önce:** Dilruba D12, Zümre Z12, Zümre Z13
  - **Bitti sayılması için:** Bütün grafikler results/ içinde
  - **Bunu bekleyen:** Ece E13, Dilruba D14, Zümre Z14, Ece E15
- [ ] **D14** · 3 Ocak · 2. bölgenin yorumu: nerede ve neden hata var?
  - **Durum:** ⛔ BEKLE, önce: Dilruba D13 (hata grafikleri)
  - **Önce:** Dilruba D13
  - **Bitti sayılması için:** Bulgu ve olası neden ayrı yazıldı
  - **Bunu bekleyen:** Dilruba D17
- [ ] **D15** · 2 Ocak - 3 Ocak · main.m'yi kendi bilgisayarında çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E12 (main.m)
  - **Önce:** Ece E12
  - **Bitti sayılması için:** Aynı sonuçlar çıktı
  - **Bunu bekleyen:** Zümre Z20
- [ ] **D16** · 2 Ocak - 3 Ocak · Rapor: keşif, özellikler, M1
  - **Durum:** ⛔ BEKLE, önce: Dilruba D8 (modelProfil.m); Dilruba D10 (kesifGrafik.m)
  - **Önce:** Dilruba D8, Dilruba D10
  - **Bitti sayılması için:** Bölümler ortak dosyada
  - **Bunu bekleyen:** Dilruba D17
- [ ] **D17** · 4 Ocak · Rapor: tartışma (neden, nerede başarılı, nerede hatalı)
  - **Durum:** ⛔ BEKLE, önce: Dilruba D16 (rapor: keşif, özellikler, M1); Ece E13 (1. bölgenin yorumu); Dilruba D14 (2. bölgenin yorumu); Zümre Z14 (3. bölgenin yorumu)
  - **Önce:** Dilruba D16, Ece E13, Dilruba D14, Zümre Z14
  - **Bitti sayılması için:** Üç bölge de tartışıldı
  - **Bunu bekleyen:** Zümre Z17, Dilruba D19
- [ ] **D18** · 4 Ocak · Raporun tamamını oku, hataları düzelt
  - **Durum:** ⛔ BEKLE, önce: Zümre Z17 (rapor: özet, sınırlar, sonuç)
  - **Önce:** Zümre Z17
  - **Bitti sayılması için:** Okundu
  - **Bunu bekleyen:** Zümre Z20
- [ ] **D19** · 5 Ocak · Slaytlar: keşif, özellikler, M1
  - **Durum:** ⛔ BEKLE, önce: Dilruba D17 (rapor: tartışma)
  - **Önce:** Dilruba D17
  - **Bitti sayılması için:** 8 dakikalık bölüm
  - **Bunu bekleyen:** Ece E18, Dilruba D20, Zümre Z19
- [ ] **D20** · 5 Ocak · İki prova yap; birinde Ece'nin bölümünü anlat
  - **Durum:** ⛔ BEKLE, önce: Ece E17 (slaytlar); Dilruba D19 (slaytlar); Zümre Z18 (slaytlar)
  - **Önce:** Ece E17, Dilruba D19, Zümre Z18
  - **Bitti sayılması için:** 30 dakikanın altında
  - **Bunu bekleyen:** Zümre Z20
- [ ] **D21** · 8 Ocak · Sunum: 8 Ocak, Ofis F-309
  - **Durum:** ⛔ BEKLE, önce: Ece E20 (teslim)
  - **Önce:** Ece E20
  - **Bitti sayılması için:** Sunum yapıldı

### Bireysel çalışma: Dilruba

- [ ] **DB1** · 27 Aralık - 28 Aralık · Çalış: mantıksal indeks (Uyg soru 4), mod (Döngü s.31)
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Hafta sonunu bulan satırı bakmadan yazdım
- [ ] **DB2** · 29 Aralık - 31 Aralık · Çalış: plot, subplot, scatter (Grafik s.9-18), bar, histogram (Çubuk s.3-7)
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Başlıklı bir grafik çizdim
- [ ] **DB3** · 6 Ocak - 7 Ocak · Çalış: onIsle, modelDegisim, performansHesapla kodlarını satır satır anlat
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Takılmadan anlattım
- [ ] **DB4** · 7 Ocak · Çalış: MAE, RMSE, MAPE, R² ve olası hoca soruları
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Formülleri bakmadan yazdım

## Zümre

### Proje işleri: Zümre

- [ ] **Z1** · 26 Aralık · Planı (Sürüm 8) oku ve onayla
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Gruba "onay" yazıldı
  - **Bunu bekleyen:** Ece E4, Zümre Z3
- [ ] **Z2** · 26 Aralık · Daveti kabul et, depoyu bilgisayarına al, ver ile sürümüne bak
  - **Durum:** ⛔ BEKLE, önce: Ece E3 (veri dosyası depoda)
  - **Önce:** Ece E3
  - **Bitti sayılması için:** Depo açılıyor; MATLAB R2020a veya yenisi
  - **Bunu bekleyen:** Zümre Z3
- [ ] **Z3** · 27 Aralık · performansHesapla.m: MAE, RMSE, MAPE, R²
  - **Durum:** ⛔ BEKLE, önce: Zümre Z2 (depo kurulumu); Ece E2 (plan onayı); Dilruba D1 (plan onayı); Zümre Z1 (plan onayı)
  - **Önce:** Zümre Z2, Ece E2, Dilruba D1, Zümre Z1
  - **Bitti sayılması için:** Elle hesaplanan küçük örnekle aynı sonuç
  - **Bunu bekleyen:** Zümre Z6, Ece E6
- [ ] **Z4** · 27 Aralık - 28 Aralık · veriYukle.m'yi kendi bilgisayarında çalıştır ve incele
  - **Durum:** ⛔ BEKLE, önce: Ece E4 (veriYukle.m)
  - **Önce:** Ece E4
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Ece E5
- [ ] **Z5** · 28 Aralık · onIsle.m'yi kendi bilgisayarında çalıştır ve incele
  - **Durum:** ⛔ BEKLE, önce: Ece E5 (onIsle.m)
  - **Önce:** Ece E5
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Dilruba D5, Ece E7
- [ ] **Z6** · 28 Aralık · referansTahmin.m: R1 ve R2
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m)
  - **Önce:** Zümre Z3
  - **Bitti sayılması için:** İki tahmin sütunu üretiyor
  - **Bunu bekleyen:** Ece E6, Zümre Z9
- [ ] **Z7** · 30 Aralık · veriBol.m: zaman sırasıyla böl
  - **Durum:** ⛔ BEKLE, önce: Dilruba D5 (ozellikCikar.m); Ece E8 (ozellikCikar.m incelemesi)
  - **Önce:** Dilruba D5, Ece E8
  - **Bitti sayılması için:** 5.996 / 1.285 / 1.286 satır
  - **Bunu bekleyen:** Dilruba D6, Zümre Z8, Ece E9, Dilruba D8, Zümre Z9, Dilruba D10
- [ ] **Z8** · 30 Aralık · kontroller.m: 4. denetim (bölmelerin tarih sırası)
  - **Durum:** ⛔ BEKLE, önce: Ece E7 (kontroller.m); Zümre Z7 (veriBol.m)
  - **Önce:** Ece E7, Zümre Z7
  - **Bitti sayılması için:** Denetim hatasız geçiyor
  - **Bunu bekleyen:** Ece E12
- [ ] **Z9** · 31 Aralık · R1 ve R2'nin doğrulama sonuçlarını çıkar
  - **Durum:** ⛔ BEKLE, önce: Zümre Z6 (referansTahmin.m); Zümre Z7 (veriBol.m); Dilruba D6 (veriBol.m incelemesi); Ece E6 (performansHesapla.m ve referansTahmin.m incelemesi)
  - **Önce:** Zümre Z6, Zümre Z7, Dilruba D6, Ece E6
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si
  - **Bunu bekleyen:** Ece E11, Zümre Z16
- [ ] **Z10** · 1 Ocak · modelSaatlik.m (M3): ağırlıkları her saat için ara
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m); Dilruba D9 (modelDegisim.m incelemesi)
  - **Önce:** Ece E9, Dilruba D9
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si
  - **Bunu bekleyen:** Ece E10, Ece E11, Zümre Z16
- [ ] **Z11** · 1 Ocak · modelProfil.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Dilruba D8 (modelProfil.m)
  - **Önce:** Dilruba D8
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Ece E11
- [ ] **Z12** · 2 Ocak · Seçilen modeli test verisinde BİR KEZ çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E12 (main.m); Dilruba D11 (özellik katkısı)
  - **Önce:** Ece E12, Dilruba D11
  - **Bitti sayılması için:** Test tablosu results/ içinde
  - **Bunu bekleyen:** Dilruba D13
- [ ] **Z13** · 2 Ocak - 3 Ocak · hataAnalizi.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Dilruba D12 (hataAnalizi.m)
  - **Önce:** Dilruba D12
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Dilruba D13
- [ ] **Z14** · 3 Ocak · 3. bölgenin yorumu: nerede ve neden hata var?
  - **Durum:** ⛔ BEKLE, önce: Dilruba D13 (hata grafikleri)
  - **Önce:** Dilruba D13
  - **Bitti sayılması için:** Bulgu ve olası neden ayrı yazıldı
  - **Bunu bekleyen:** Dilruba D17
- [ ] **Z15** · 2 Ocak - 3 Ocak · main.m'yi kendi bilgisayarında çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E12 (main.m)
  - **Önce:** Ece E12
  - **Bitti sayılması için:** Aynı sonuçlar çıktı
  - **Bunu bekleyen:** Zümre Z20
- [ ] **Z16** · 2 Ocak - 3 Ocak · Rapor: problem, bölme, ölçütler, referanslar, M3
  - **Durum:** ⛔ BEKLE, önce: Zümre Z9 (R1 ve R2 sonuçları); Zümre Z10 (modelSaatlik.m)
  - **Önce:** Zümre Z9, Zümre Z10
  - **Bitti sayılması için:** Bölümler ortak dosyada
  - **Bunu bekleyen:** Zümre Z17
- [ ] **Z17** · 4 Ocak · Rapor: özet, sınırlar, sonuç; bölümleri birleştir
  - **Durum:** ⛔ BEKLE, önce: Zümre Z16 (rapor: problem, bölme, ölçütler, referanslar, M3); Ece E15 (rapor: sonuçlar); Dilruba D17 (rapor: tartışma)
  - **Önce:** Zümre Z16, Ece E15, Dilruba D17
  - **Bitti sayılması için:** Tek rapor dosyası
  - **Bunu bekleyen:** Ece E16, Dilruba D18, Zümre Z18
- [ ] **Z18** · 5 Ocak · Slaytlar: problem, bölme, ölçütler, M3; slaytları birleştir
  - **Durum:** ⛔ BEKLE, önce: Zümre Z17 (rapor: özet, sınırlar, sonuç)
  - **Önce:** Zümre Z17
  - **Bitti sayılması için:** 8 dakikalık bölüm, tek dosya
  - **Bunu bekleyen:** Ece E18, Dilruba D20, Zümre Z19
- [ ] **Z19** · 5 Ocak · İki prova yap; birinde Dilruba'nın bölümünü anlat
  - **Durum:** ⛔ BEKLE, önce: Ece E17 (slaytlar); Dilruba D19 (slaytlar); Zümre Z18 (slaytlar)
  - **Önce:** Ece E17, Dilruba D19, Zümre Z18
  - **Bitti sayılması için:** 30 dakikanın altında
  - **Bunu bekleyen:** Zümre Z20
- [ ] **Z20** · 5 Ocak · PROJE BİTTİ: rapor, kod ve sunumu istek tablosuyla karşılaştır
  - **Durum:** ⛔ BEKLE, önce: Ece E18 (iki prova); Dilruba D20 (iki prova); Zümre Z19 (iki prova); Ece E16 (rapor okuması); Dilruba D18 (rapor okuması); Dilruba D15 (main.m denemesi); Zümre Z15 (main.m denemesi)
  - **Önce:** Ece E18, Dilruba D20, Zümre Z19, Ece E16, Dilruba D18, Dilruba D15, Zümre Z15
  - **Bitti sayılması için:** Teslim paketi hazır (Plan Bölüm 1.3)
  - **Bunu bekleyen:** Ece E19, Ece E20, Ece EB3, Dilruba DB3, Zümre ZB3, Ece EB4, Dilruba DB4, Zümre ZB4
- [ ] **Z21** · 8 Ocak · Sunum: 8 Ocak, Ofis F-309; kapanış notunu yaz
  - **Durum:** ⛔ BEKLE, önce: Ece E20 (teslim)
  - **Önce:** Ece E20
  - **Bitti sayılması için:** Sunum yapıldı, not depoda

### Bireysel çalışma: Zümre

- [ ] **ZB1** · 27 Aralık - 28 Aralık · Çalış: fonksiyon yazma (Fonksiyonlar s.4-9), mean, std (Fonk s.23)
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** RMSE fonksiyonunu bakmadan yazdım
- [ ] **ZB2** · 29 Aralık - 31 Aralık · Çalış: iç içe for ve if (Döngü s.12-22)
  - **Durum:** ▶ BAŞLA
  - **Bitti sayılması için:** Ağırlık arama döngüsünü kâğıtta anlattım
- [ ] **ZB3** · 6 Ocak - 7 Ocak · Çalış: veriYukle, ozellikCikar, hataAnalizi kodlarını satır satır anlat
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Takılmadan anlattım
- [ ] **ZB4** · 7 Ocak · Çalış: MAE, RMSE, MAPE, R² ve olası hoca soruları
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Formülleri bakmadan yazdım
