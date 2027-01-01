# Yapılacaklar

Proje 5 Ocak'ta biter. 6-7 Ocak teslim ve bireysel çalışma, 8 Ocak 17:00-17:30 sunum (Ofis F-309).

## Nasıl kullanılır?

1. Kendi bölümünde işin **Durum** satırına bak. BEKLE yazıyorsa başlama; kimi beklediğin yazar.
2. Bitirdiğin işi tikle: bu dosyayı GitHub'da aç, kalem simgesine bas, işin başındaki `[ ]` işaretini `[x]` yap. Altındaki **Yapıldı** satırına tarihi, saati ve adını yaz, sonra **Commit changes** de. Örnek: `1 Ocak 2027 14:30, Zümre`
3. İşi bitirdiğin anda tikle, sona bırakma. Yalnızca kendi bölümünü tikle. Yapılmayan iş açık kalır.
4. Durum satırı tik atınca kendiliğinden değişmez, sonraki güncellemede yenilenir. Emin olmak için **Önce** satırındaki işlerin tikli olup olmadığına bak.

## Şu an sıra kimde?

| Kişi | Biten | Şu an başlayabileceği işler |
|---|---|---|
| Ece | 7 / 25 | **E14** Rapor: veri seti, ön işleme<br>**EB1** Çalış: textscan (Dosya s.29), sscanf (s.16), datetime (s.54)<br>**EB2** Çalış: iç içe for ve if (Döngü s.12-22) |
| Dilruba | 6 / 25 | **DB1** Çalış: mantıksal indeks (Uyg soru 4), mod (Döngü s.31)<br>**DB2** Çalış: plot, subplot, scatter (Grafik s.9-18), bar, histogram (Çubuk s.3-7) |
| Zümre | 4 / 25 | **Z3** performansHesapla.m: MAE, RMSE, MAPE, R²<br>**Z7** veriBol.m: zaman sırasıyla böl<br>**ZB1** Çalış: fonksiyon yazma (Fonksiyonlar s.4-9), mean, std (Fonk s.23)<br>**ZB2** Çalış: iç içe for ve if (Döngü s.12-22) |

## Hazır kodlar nereden alınacak?

Bazı dosyaların ilk hâli Zümre'nin deposunda hazır: [zumre-uykun/enerji-tuketimi-tahmini](https://github.com/zumre-uykun/enerji-tuketimi-tahmini). Hangi dosyayı kimin alacağı, hangi adla ekleyeceği ve neyi değiştireceği kendi işinin altındaki **Nasıl yapılacak** bölümünde yazar.

- Yalnızca kendi işinde yazan dosyayı al: bağlantıyı aç, kodu kopyala, bu depoda kendi dalına ekle. İki depoyu git ile birleştirme.
- Alınmayacaklar: `veriYukle`, `onIsle`, `ozellikCikar`, `modelRegresyon`, `modelGenis`, `enerjiGUI`, `testEt`, `yeniSekil` ve veri dosyası.
- Sayıları elle yazma. Kod bu depodaki `data/raw` verisiyle çalışınca aşağıdaki RMSE tablosundaki değerler çıkmalı.

## Güncel takvim: 1-5 Ocak

Modeller planlanandan geç kaldığı için kalan işler 1 Ocak'ta yeniden sıralandı. Kişilerin iş paketleri değişmedi. Plandaki takvimin yerine bu tablo geçerlidir.

| Gün | Ece | Dilruba | Zümre | Gün sonunda |
|---|---|---|---|---|
| 1 Ocak | E9 (M2), E14 | D8 (M1), D10 | **Z3, Z7 (önce bunlar)**, Z6, Z8 | M1 ve M2 çalışıyor |
| 2 Ocak | E6, E10, E11, E12, E14 | D6, D9, D10, D11, D12 | Z9, Z10 (M3), Z11, Z13 | Model seçildi, `main.m` çalışıyor |
| 3 Ocak | E13 | D13, D14, D15, D16 | Z12 (test, bir kez), Z14, Z15, Z16 | Test sonucu, grafikler ve yorumlar hazır |
| 4 Ocak | E15, E16 | D17, D18 | Z17 | Rapor bitti |
| 5 Ocak | E17, E18 | D19, D20 | Z18, Z19, Z20 | Sunum ve iki prova bitti |

Kod incelemeleri kod yazmayı bekletmez, ama hepsi test çalıştırılmadan (Z12) önce biter.

## Fonksiyonların ortak düzeni

Herkes aynı düzeni kullanırsa dosyalar `main.m` içinde doğrudan birleşir. `F`, `ozellikCikar.m` çıktısıdır (8.567 satır). `egitim`, `dogrulama` ve `test` aynı uzunlukta mantıksal sütunlardır. Modeller yalnızca `egitim` satırlarından öğrenir, 8.567 satırın hepsi için tahmin verir.

| Dosya | Yazan | Tanım |
|---|---|---|
| `veriBol.m` | Zümre | `[egitim, dogrulama, test] = veriBol(F)` |
| `performansHesapla.m` | Zümre | `[MAE, RMSE, MAPE, R2] = performansHesapla(gercek, tahmin)` |
| `referansTahmin.m` | Zümre | `[R1, R2] = referansTahmin(S, F, bolge)` |
| `modelProfil.m` | Dilruba | `tahmin = modelProfil(F, egitim, bolge)` |
| `modelDegisim.m` | Ece | `[tahmin, w1, w2] = modelDegisim(F, egitim, bolge)` |
| `modelSaatlik.m` | Zümre | `[tahmin, w1, w2] = modelSaatlik(F, egitim, bolge)` |
| `kesifGrafik.m` | Dilruba | `kesifGrafik(F, egitim)` |
| `hataAnalizi.m` | Dilruba | `hataAnalizi(F, egitim, satirlar, tahmin, bolge)` |
| `kontroller.m` | Ortak | `kontroller(dosya, T, S, F, egitim, dogrulama, test)` |

`F` içinde `bolge` numaralı bölgenin sütunları: tüketim `7+bolge`, önceki saat `13+bolge`, dünkü artış `16+bolge`, geçen haftaki artış `19+bolge`.

### Beklenen doğrulama RMSE değerleri (kW)

Kodunuz farklı bir sayı veriyorsa durup nedenini bulun. Test sonuçları buraya yazılmaz; onlar 3 Ocak'ta Z12 ile çıkar.

| Bölge | R1 | R2 | M1 | M2 | M3 |
|---|---|---|---|---|---|
| 1 | 2.723 | 1.631 | 2.962 | 682 | 677 |
| 2 | 1.788 | 1.921 | 2.511 | 492 | 491 |
| 3 | 1.394 | 818 | 7.028 | 390 | 403 |

## Ece

### Proje işleri: Ece

- [x] **E1** · 26 Aralık · GitHub deposunu aç, Dilruba ve Zümre'yi davet et
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 17:47, Ece
  - **Bitti sayılması için:** İki davet gitti (Plan Bölüm 9)
  - **Bunu bekleyen:** Ece E3
- [x] **E2** · 26 Aralık · Planı (Sürüm 8) oku ve onayla
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 18:35, Ece
  - **Bitti sayılması için:** Gruba "onay" yazıldı
  - **Bunu bekleyen:** Ece E4, Zümre Z3
- [x] **E3** · 26 Aralık · data/raw klasörünü ve CSV dosyasını depoya koy (ders slaytlarını yükleme)
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 18:00, Ece (Claude yardımıyla)
  - **Önce:** Ece E1
  - **Bitti sayılması için:** Dosya GitHub'da görünüyor
  - **Bunu bekleyen:** Dilruba D3, Zümre Z2, Ece E4
- [x] **E4** · 27 Aralık · veriYukle.m: CSV'yi oku, tarihleri çevir
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 18:39, Ece (Claude yardımıyla)
  - **Önce:** Ece E3, Ece E2, Dilruba D1, Zümre Z1
  - **Bitti sayılması için:** 52.416 satır, 9 sütun
  - **Bunu bekleyen:** Zümre Z4, Ece E5
- [x] **E5** · 28 Aralık · onIsle.m: beş denetim ve saatlik tablo
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 20:00, Ece (Claude yardımıyla)
  - **Önce:** Ece E4, Zümre Z4
  - **Bitti sayılması için:** 8.736 satır; öncesi/sonrası sayıları kayıtlı
  - **Bunu bekleyen:** Zümre Z5, Dilruba D5, Ece E7, Ece E14
- [x] **E7** · 29 Aralık · kontroller.m: 1. ve 2. denetim
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 20:04, Ece (Claude yardımıyla)
  - **Önce:** Ece E5, Zümre Z5
  - **Bitti sayılması için:** İki denetim hatasız geçiyor
  - **Bunu bekleyen:** Dilruba D7, Zümre Z8
- [x] **E8** · 29 Aralık - 30 Aralık · ozellikCikar.m'yi incele
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 31 Aralık 2026 12:05, Ece (Claude yardımıyla)
  - **Önce:** Dilruba D5
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z7
- [ ] **E9** · 1 Ocak · modelDegisim.m (M2): iki ağırlığı döngüyle ara
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m); Zümre Z7 (veriBol.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z3, Zümre Z7
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si yukarıdaki RMSE tablosuyla aynı
  - **Nasıl yapılacak:**
    1. Hazır dosya yok, sıfırdan yazılacak. Döngü örneği: Plan Bölüm 10.5
    2. Bu depoya `modelDegisim.m` adıyla, `ozellik/model-m2` dalına ekle
    3. İlk satır: `function [tahmin, w1, w2] = modelDegisim(F, egitim, bolge)`
  - **Bunu bekleyen:** Zümre Z10, Dilruba D9, Ece E11, Dilruba D11, Ece E15
- [ ] **E6** · 1 Ocak - 2 Ocak · performansHesapla.m ve referansTahmin.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m); Zümre Z6 (referansTahmin.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z3, Zümre Z6
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z12
- [ ] **E10** · 2 Ocak · modelSaatlik.m ve kesifGrafik.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Zümre Z10 (modelSaatlik.m); Dilruba D10 (kesifGrafik.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z10, Dilruba D10
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z12
- [ ] **E11** · 2 Ocak · Karşılaştırma tablosu ve model seçimi (yalnız doğrulama)
  - **Durum:** ⛔ BEKLE, önce: Zümre Z9 (R1 ve R2 sonuçları); Zümre Z10 (modelSaatlik.m); Dilruba D8 (modelProfil.m); Ece E9 (modelDegisim.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z9, Zümre Z10, Dilruba D8, Ece E9
  - **Bitti sayılması için:** Seçilen model ve gerekçesi yazılı
  - **Bunu bekleyen:** Ece E12
- [ ] **E12** · 2 Ocak · main.m: bütün adımları sırayla çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E11 (model seçimi); Zümre Z8 (kontroller.m)
  - **Yapıldı:** -
  - **Önce:** Ece E11, Dilruba D7, Zümre Z8
  - **Bitti sayılması için:** Tek komutla hatasız çalışıyor
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`main.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/main.m) dosyasını aç, yalnızca akışını örnek al
    2. Bu depoya `main.m` adıyla, `ozellik/ana-program` dalına ekle
    3. Yukarıdaki ortak düzendeki fonksiyonları çağır. Alma: `modelRegresyon`, `modelGenis`, `enerjiGUI`, `kron` ve `yeniSekil` geçen satırlar
    4. Başına yaz: `Yazan: Ece İrem ŞAŞ`, altına `Akış taslağı: Zümre UYKUN`
  - **Bunu bekleyen:** Zümre Z12, Dilruba D15, Zümre Z15
- [ ] **E14** · 1 Ocak - 2 Ocak · Rapor: veri seti, ön işleme
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Önce:** Ece E5
  - **Bitti sayılması için:** Bölümler ortak dosyada
  - **Bunu bekleyen:** Ece E15
- [ ] **E13** · 3 Ocak · 1. bölgenin yorumu: nerede ve neden hata var?
  - **Durum:** ⛔ BEKLE, önce: Dilruba D13 (hata grafikleri)
  - **Yapıldı:** -
  - **Önce:** Dilruba D13
  - **Bitti sayılması için:** Bulgu ve olası neden ayrı yazıldı
  - **Bunu bekleyen:** Ece E15, Dilruba D17
- [ ] **E15** · 4 Ocak · Rapor: M2 ve sonuçlar; her sayıyı kodla karşılaştır
  - **Durum:** ⛔ BEKLE, önce: Ece E14 (rapor: veri seti, ön işleme); Ece E9 (modelDegisim.m); Ece E13 (1. bölgenin yorumu); Dilruba D13 (hata grafikleri); Dilruba D11 (özellik katkısı)
  - **Yapıldı:** -
  - **Önce:** Ece E14, Ece E9, Ece E13, Dilruba D13, Dilruba D11
  - **Bitti sayılması için:** Bütün sayılar koddan
  - **Bunu bekleyen:** Zümre Z17, Ece E17
- [ ] **E16** · 4 Ocak · Raporun tamamını oku, hataları düzelt
  - **Durum:** ⛔ BEKLE, önce: Zümre Z17 (rapor: özet, sınırlar, sonuç)
  - **Yapıldı:** -
  - **Önce:** Zümre Z17
  - **Bitti sayılması için:** Okundu
  - **Bunu bekleyen:** Zümre Z20
- [ ] **E17** · 5 Ocak · Slaytlar: veri seti, ön işleme, M2
  - **Durum:** ⛔ BEKLE, önce: Ece E15 (rapor: M2 ve sonuçlar)
  - **Yapıldı:** -
  - **Önce:** Ece E15
  - **Bitti sayılması için:** 8 dakikalık bölüm
  - **Bunu bekleyen:** Ece E18, Dilruba D20, Zümre Z19
- [ ] **E18** · 5 Ocak · İki prova yap; birinde Zümre'nin bölümünü anlat
  - **Durum:** ⛔ BEKLE, önce: Ece E17 (slaytlar); Dilruba D19 (slaytlar); Zümre Z18 (slaytlar)
  - **Yapıldı:** -
  - **Önce:** Ece E17, Dilruba D19, Zümre Z18
  - **Bitti sayılması için:** 30 dakikanın altında
  - **Bunu bekleyen:** Zümre Z20
- [ ] **E19** · 6 Ocak · Teslim paketini son kez kontrol et
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Dosyalar açılıyor, eksik yok
  - **Bunu bekleyen:** Ece E20
- [ ] **E20** · 6 Ocak · Projeyi teslim et
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü); Ece E19 (teslim paketi)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20, Ece E19
  - **Bitti sayılması için:** Teslim edildiği ekranda görüldü
  - **Bunu bekleyen:** Ece E21, Dilruba D21, Zümre Z21
- [ ] **E21** · 8 Ocak · Sunum: 8 Ocak, 17:00-17:30, Ofis F-309
  - **Durum:** ⛔ BEKLE, önce: Ece E20 (teslim)
  - **Yapıldı:** -
  - **Önce:** Ece E20
  - **Bitti sayılması için:** Sunum yapıldı

### Bireysel çalışma: Ece

- [ ] **EB1** · 1 Ocak - 2 Ocak · Çalış: textscan (Dosya s.29), sscanf (s.16), datetime (s.54)
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Bitti sayılması için:** Üç satır örneği bakmadan yazdım
- [ ] **EB2** · 1 Ocak - 3 Ocak · Çalış: iç içe for ve if (Döngü s.12-22)
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Bitti sayılması için:** Ağırlık arama döngüsünü kâğıtta anlattım
- [ ] **EB3** · 6 Ocak - 7 Ocak · Çalış: modelProfil, hataAnalizi, modelSaatlik kodlarını satır satır anlat
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Takılmadan anlattım
- [ ] **EB4** · 7 Ocak · Çalış: MAE, RMSE, MAPE, R² ve olası hoca soruları
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Formülleri bakmadan yazdım

## Dilruba

### Proje işleri: Dilruba

- [x] **D1** · 26 Aralık · Planı (Sürüm 8) oku ve onayla
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 18:36, Dilruba (Ece bildirdi)
  - **Bitti sayılması için:** Gruba "onay" yazıldı
  - **Bunu bekleyen:** Ece E4, Zümre Z3
- [x] **D2** · 26 Aralık · Sunum saatini tablodan seç
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 19:49, ekip (Ece bildirdi): 17:00-17:30
  - **Bitti sayılması için:** Saat grupta paylaşıldı
- [x] **D3** · 26 Aralık · Daveti kabul et, depoyu bilgisayarına al, ver ile sürümüne bak
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 31 Aralık 2026 11:57, Dilruba (Claude yardımıyla)
  - **Önce:** Ece E3
  - **Bitti sayılması için:** Depo açılıyor; MATLAB R2020a veya yenisi
  - **Bunu bekleyen:** Dilruba D4
- [x] **D4** · 27 Aralık · README.md'yi oku ve kontrol et
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 31 Aralık 2026 12:10, Dilruba (Claude yardımıyla)
  - **Önce:** Dilruba D3
  - **Bitti sayılması için:** Depoda okunuyor
- [x] **D5** · 29 Aralık · ozellikCikar.m: saat, hafta sonu, artışlar, sıcaklık farkı
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 31 Aralık 2026 11:57, Dilruba (Claude yardımıyla)
  - **Önce:** Ece E5, Zümre Z5
  - **Bitti sayılması için:** 8.567 satır
  - **Bunu bekleyen:** Ece E8, Dilruba D7, Zümre Z7
- [x] **D7** · 30 Aralık · kontroller.m: 3. denetim (kayıtlar beklenen zamanda mı)
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 31 Aralık 2026 12:10, Dilruba (Claude yardımıyla)
  - **Önce:** Ece E7, Dilruba D5
  - **Bitti sayılması için:** Denetim hatasız geçiyor
  - **Bunu bekleyen:** Ece E12
- [ ] **D8** · 1 Ocak · modelProfil.m (M1): gün türü ve saat ortalaması
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m); Zümre Z7 (veriBol.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z3, Zümre Z7
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si yukarıdaki RMSE tablosuyla aynı
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`modelProfil.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/modelProfil.m) dosyasını al
    2. Bu depoya `modelProfil.m` adıyla, `ozellik/model-m1` dalına ekle
    3. İlk satır: `function tahmin = modelProfil(F, egitim, bolge)`
    4. Değiştir: `B.saat` yerine `F.saat`, `B.haftaSonu` yerine `F.haftaSonu`, `B.y` yerine `F{:, 7+bolge}`. Tahmin 8.567 satırın hepsi için hesaplansın
    5. Başına yaz: `Yazan: Zümre UYKUN, uyarlayan: Dilruba TAN`
  - **Bunu bekleyen:** Zümre Z11, Dilruba D12, Ece E11, Dilruba D16
- [ ] **D10** · 1 Ocak - 2 Ocak · kesifGrafik.m: eğitim verisinin grafikleri
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z7
  - **Bitti sayılması için:** Başlık, eksen adları ve ızgara tam
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`kesifGrafik.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/kesifGrafik.m) dosyasını al
    2. Bu depoya `kesifGrafik.m` adıyla, `ozellik/kesif-grafikleri` dalına ekle
    3. İlk satır: `function kesifGrafik(F, egitim)`
    4. Değiştir: yalnızca `F(egitim, :)` satırlarını çiz. Saat, gün ve hafta sonu için `F.saat`, `F.gun`, `F.haftaSonu` kullan. `yeniSekil` yerine `figure` yaz. `set(gca, ...)` içinde yalnızca `XTickLabel` kullan. Grafikleri `results` klasörüne kaydet
    5. Başına yaz: `Yazan: Zümre UYKUN, uyarlayan: Dilruba TAN`
  - **Bunu bekleyen:** Ece E10, Dilruba D16
- [ ] **D6** · 1 Ocak - 2 Ocak · veriBol.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z7
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z12
- [ ] **D9** · 2 Ocak · modelDegisim.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m)
  - **Yapıldı:** -
  - **Önce:** Ece E9
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z12
- [ ] **D12** · 2 Ocak · hataAnalizi.m: saat, gün, bölge, düzey, en kötü 10
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m); Zümre Z7 (veriBol.m); Dilruba D8 (modelProfil.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z3, Zümre Z7, Dilruba D8
  - **Bitti sayılması için:** Doğrulama verisinde çalışıyor
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`hataAnalizi.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/hataAnalizi.m) dosyasını al
    2. Bu depoya `hataAnalizi.m` adıyla, `ozellik/hata-analizi` dalına ekle
    3. İlk satır: `function hataAnalizi(F, egitim, satirlar, tahmin, bolge)`
    4. Değiştir: `B.test` yerine `satirlar`, `O.Saat` ve `O.HaftaSonu` yerine `F.saat` ve `F.haftaSonu`, `B.y` yerine `F{:, 7+bolge}`, `yeniSekil` yerine `figure`. `modelAdi` ve `klasor` girdilerini çıkar, grafikleri `results` klasörüne kaydet
    5. Slaytlarda yok, çıkar: `datestr`, `round`, `ylim`. `round` yerine `floor`; en kötü 10 tahmin için `sortrows` ve `writetable` kullan
    6. Yalnızca doğrulama satırlarıyla dene, test verisine dokunma
    7. Başına yaz: `Yazan: Zümre UYKUN, uyarlayan: Dilruba TAN`
  - **Bunu bekleyen:** Zümre Z13, Dilruba D13
- [ ] **D11** · 2 Ocak · Özellik katkısı: w1 = 0, w2 = 0 ve sıcaklık denemesi
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m)
  - **Yapıldı:** -
  - **Önce:** Ece E9
  - **Bitti sayılması için:** Katkı tablosu hazır
  - **Bunu bekleyen:** Zümre Z12, Ece E15
- [ ] **D13** · 3 Ocak · Test sonucunun hata grafikleri ve Pareto
  - **Durum:** ⛔ BEKLE, önce: Dilruba D12 (hataAnalizi.m); Zümre Z12 (test sonucu); Zümre Z13 (hataAnalizi.m incelemesi)
  - **Yapıldı:** -
  - **Önce:** Dilruba D12, Zümre Z12, Zümre Z13
  - **Bitti sayılması için:** Bütün grafikler results/ içinde
  - **Bunu bekleyen:** Ece E13, Dilruba D14, Zümre Z14, Ece E15
- [ ] **D14** · 3 Ocak · 2. bölgenin yorumu: nerede ve neden hata var?
  - **Durum:** ⛔ BEKLE, önce: Dilruba D13 (hata grafikleri)
  - **Yapıldı:** -
  - **Önce:** Dilruba D13
  - **Bitti sayılması için:** Bulgu ve olası neden ayrı yazıldı
  - **Bunu bekleyen:** Dilruba D17
- [ ] **D15** · 3 Ocak · main.m'yi kendi bilgisayarında çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E12 (main.m)
  - **Yapıldı:** -
  - **Önce:** Ece E12
  - **Bitti sayılması için:** Aynı sonuçlar çıktı
  - **Bunu bekleyen:** Zümre Z20
- [ ] **D16** · 2 Ocak - 3 Ocak · Rapor: keşif, özellikler, M1
  - **Durum:** ⛔ BEKLE, önce: Dilruba D8 (modelProfil.m); Dilruba D10 (kesifGrafik.m)
  - **Yapıldı:** -
  - **Önce:** Dilruba D8, Dilruba D10
  - **Bitti sayılması için:** Bölümler ortak dosyada
  - **Bunu bekleyen:** Dilruba D17
- [ ] **D17** · 4 Ocak · Rapor: tartışma (neden, nerede başarılı, nerede hatalı)
  - **Durum:** ⛔ BEKLE, önce: Dilruba D16 (rapor: keşif, özellikler, M1); Ece E13 (1. bölgenin yorumu); Dilruba D14 (2. bölgenin yorumu); Zümre Z14 (3. bölgenin yorumu)
  - **Yapıldı:** -
  - **Önce:** Dilruba D16, Ece E13, Dilruba D14, Zümre Z14
  - **Bitti sayılması için:** Üç bölge de tartışıldı
  - **Bunu bekleyen:** Zümre Z17, Dilruba D19
- [ ] **D18** · 4 Ocak · Raporun tamamını oku, hataları düzelt
  - **Durum:** ⛔ BEKLE, önce: Zümre Z17 (rapor: özet, sınırlar, sonuç)
  - **Yapıldı:** -
  - **Önce:** Zümre Z17
  - **Bitti sayılması için:** Okundu
  - **Bunu bekleyen:** Zümre Z20
- [ ] **D19** · 5 Ocak · Slaytlar: keşif, özellikler, M1
  - **Durum:** ⛔ BEKLE, önce: Dilruba D17 (rapor: tartışma)
  - **Yapıldı:** -
  - **Önce:** Dilruba D17
  - **Bitti sayılması için:** 8 dakikalık bölüm
  - **Bunu bekleyen:** Ece E18, Dilruba D20, Zümre Z19
- [ ] **D20** · 5 Ocak · İki prova yap; birinde Ece'nin bölümünü anlat
  - **Durum:** ⛔ BEKLE, önce: Ece E17 (slaytlar); Dilruba D19 (slaytlar); Zümre Z18 (slaytlar)
  - **Yapıldı:** -
  - **Önce:** Ece E17, Dilruba D19, Zümre Z18
  - **Bitti sayılması için:** 30 dakikanın altında
  - **Bunu bekleyen:** Zümre Z20
- [ ] **D21** · 8 Ocak · Sunum: 8 Ocak, 17:00-17:30, Ofis F-309
  - **Durum:** ⛔ BEKLE, önce: Ece E20 (teslim)
  - **Yapıldı:** -
  - **Önce:** Ece E20
  - **Bitti sayılması için:** Sunum yapıldı

### Bireysel çalışma: Dilruba

- [ ] **DB1** · 1 Ocak - 2 Ocak · Çalış: mantıksal indeks (Uyg soru 4), mod (Döngü s.31)
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Bitti sayılması için:** Hafta sonunu bulan satırı bakmadan yazdım
- [ ] **DB2** · 1 Ocak - 3 Ocak · Çalış: plot, subplot, scatter (Grafik s.9-18), bar, histogram (Çubuk s.3-7)
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Bitti sayılması için:** Başlıklı bir grafik çizdim
- [ ] **DB3** · 6 Ocak - 7 Ocak · Çalış: onIsle, modelDegisim, performansHesapla kodlarını satır satır anlat
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Takılmadan anlattım
- [ ] **DB4** · 7 Ocak · Çalış: MAE, RMSE, MAPE, R² ve olası hoca soruları
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Formülleri bakmadan yazdım

## Zümre

### Proje işleri: Zümre

- [x] **Z1** · 26 Aralık · Planı (Sürüm 8) oku ve onayla
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 18:36, Zümre (Ece bildirdi)
  - **Bitti sayılması için:** Gruba "onay" yazıldı
  - **Bunu bekleyen:** Ece E4, Zümre Z3
- [x] **Z2** · 26 Aralık · Daveti kabul et, depoyu bilgisayarına al, ver ile sürümüne bak
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 31 Aralık 2026 11:58, Zümre (Ece bildirdi)
  - **Önce:** Ece E3
  - **Bitti sayılması için:** Depo açılıyor; MATLAB R2020a veya yenisi
  - **Bunu bekleyen:** Zümre Z3
- [x] **Z4** · 27 Aralık - 28 Aralık · veriYukle.m'yi kendi bilgisayarında çalıştır ve incele
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 20:03, Zümre (Ece bildirdi)
  - **Önce:** Ece E4
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Ece E5
- [x] **Z5** · 28 Aralık · onIsle.m'yi kendi bilgisayarında çalıştır ve incele
  - **Durum:** ✅ BİTTİ
  - **Yapıldı:** 26 Aralık 2026 20:03, Zümre (Ece bildirdi)
  - **Önce:** Ece E5
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Dilruba D5, Ece E7
- [x] **Z3** · 1 Ocak · performansHesapla.m: MAE, RMSE, MAPE, R²
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** 1 Ocak 2027 15:01, Zümre (Claude yardımıyla)
  - **Önce:** Zümre Z2, Ece E2, Dilruba D1, Zümre Z1
  - **Bitti sayılması için:** [100 120 140] ve [110 120 130] için 6,667 / 8,165 / 5,714 / 0,750
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`performansHesapla.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/performansHesapla.m) dosyasını al
    2. Bu depoya `performansHesapla.m` adıyla, `ozellik/olcut-ve-referans` dalına ekle
    3. İlk satır: `function [MAE, RMSE, MAPE, R2] = performansHesapla(gercek, tahmin)`
    4. Hesaplar aynen kalsın. Baştaki açıklamada abs için slayt sayfasını Görüntü İşleme s.17 yap
    5. Başına yaz: `Yazan: Zümre UYKUN`
  - **Bunu bekleyen:** Zümre Z6, Ece E9, Dilruba D8, Ece E6, Zümre Z9, Dilruba D12
- [x] **Z6** · 1 Ocak · referansTahmin.m: R1 ve R2
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m)
  - **Yapıldı:** 1 Ocak 2027 15:01, Zümre (Claude yardımıyla)
  - **Önce:** Zümre Z3
  - **Bitti sayılması için:** 8.567 satırlık iki tahmin sütunu üretiyor
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`referansTahmin.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/referansTahmin.m) dosyasını al
    2. Bu depoya `referansTahmin.m` adıyla, `ozellik/olcut-ve-referans` dalına ekle
    3. İlk satır: `function [R1, R2] = referansTahmin(S, F, bolge)`
    4. Değiştir: R1, `F` tablosunun `13+bolge` numaralı sütunu. R2, `S` tablosunun `7+bolge` numaralı sütununda hedef saatten 24 satır önceki değer. Hedef saatin `S` içindeki satırı `F.saatNo + 1`
    5. Başına yaz: `Yazan: Zümre UYKUN`
  - **Bunu bekleyen:** Ece E6, Zümre Z9
- [x] **Z7** · 1 Ocak · veriBol.m: zaman sırasıyla böl
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** 1 Ocak 2027 15:01, Zümre (Claude yardımıyla)
  - **Önce:** Dilruba D5, Ece E8
  - **Bitti sayılması için:** 5.996 / 1.285 / 1.286 satır
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`veriBol.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/veriBol.m) dosyasını al
    2. Bu depoya `veriBol.m` adıyla, `ozellik/veri-bolme` dalına ekle
    3. İlk satır: `function [egitim, dogrulama, test] = veriBol(F)`
    4. Kalsın: %70 ve %85 sınırları. Çıkar: ölçekleme ve `B.` ile başlayan her şey. Satır sayısını `height(F)` ile al
    5. Başına yaz: `Yazan: Zümre UYKUN`
  - **Bunu bekleyen:** Zümre Z8, Ece E9, Dilruba D8, Dilruba D10, Dilruba D6, Zümre Z9, Dilruba D12
- [x] **Z8** · 1 Ocak · kontroller.m: 4. denetim (bölmelerin tarih ve satır sırası)
  - **Durum:** ⛔ BEKLE, önce: Zümre Z7 (veriBol.m)
  - **Yapıldı:** 1 Ocak 2027 15:01, Zümre (Claude yardımıyla)
  - **Önce:** Ece E7, Zümre Z7
  - **Bitti sayılması için:** Denetim hatasız geçiyor; yeri değişen satırı yakalıyor
  - **Nasıl yapılacak:**
    1. Zümre'nin deposundaki [`kontroller.m`](https://github.com/zumre-uykun/enerji-tuketimi-tahmini/blob/5a71078/kontroller.m) dosyasını al ve yalnızca 4. denetim bölümünü kopyala
    2. Bu depodaki `kontroller.m` dosyasının sonuna, `ozellik/ana-program` dalında ekle. Dosyanın tamamını değiştirme, ilk üç denetim kalsın
    3. İlk satır: `function kontroller(dosya, T, S, F, egitim, dogrulama, test)`
    4. Değiştir: `O.SaatNo` yerine `F.saatNo`; `B.egitim`, `B.dogrulama`, `B.test` yerine `egitim`, `dogrulama`, `test`. Ayrıca `F.saatNo` her satırda tam 1 artıyor mu, onu da denetle
  - **Bunu bekleyen:** Ece E12
- [ ] **Z9** · 2 Ocak · R1 ve R2'nin doğrulama sonuçlarını çıkar
  - **Durum:** ⛔ BEKLE, önce: Zümre Z3 (performansHesapla.m); Zümre Z6 (referansTahmin.m); Zümre Z7 (veriBol.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z3, Zümre Z6, Zümre Z7
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si yukarıdaki RMSE tablosuyla aynı
  - **Bunu bekleyen:** Ece E11, Zümre Z16
- [ ] **Z10** · 2 Ocak · modelSaatlik.m (M3): ağırlıkları her saat için ara
  - **Durum:** ⛔ BEKLE, önce: Ece E9 (modelDegisim.m)
  - **Yapıldı:** -
  - **Önce:** Ece E9
  - **Bitti sayılması için:** Üç bölgenin doğrulama RMSE'si yukarıdaki RMSE tablosuyla aynı
  - **Nasıl yapılacak:**
    1. Hazır dosya yok, sıfırdan yazılacak. `modelDegisim.m` içindeki döngü 24 saatin her biri için ayrı çalışır
    2. Bu depoya `modelSaatlik.m` adıyla, `ozellik/model-m3` dalına ekle
    3. İlk satır: `function [tahmin, w1, w2] = modelSaatlik(F, egitim, bolge)`
  - **Bunu bekleyen:** Ece E10, Ece E11, Zümre Z16
- [ ] **Z11** · 2 Ocak · modelProfil.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Dilruba D8 (modelProfil.m)
  - **Yapıldı:** -
  - **Önce:** Dilruba D8
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z12
- [ ] **Z13** · 2 Ocak · hataAnalizi.m'yi incele
  - **Durum:** ⛔ BEKLE, önce: Dilruba D12 (hataAnalizi.m)
  - **Yapıldı:** -
  - **Önce:** Dilruba D12
  - **Bitti sayılması için:** Çalıştırıldı, okundu, sorun kalmadı
  - **Bunu bekleyen:** Zümre Z12, Dilruba D13
- [ ] **Z12** · 3 Ocak · Seçilen modeli test verisinde BİR KEZ çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E12 (main.m); Dilruba D11 (özellik katkısı); Ece E6 (performansHesapla.m ve referansTahmin.m incelemesi); Dilruba D6 (veriBol.m incelemesi); Dilruba D9 (modelDegisim.m incelemesi); Ece E10 (modelSaatlik.m ve kesifGrafik.m incelemesi); Zümre Z11 (modelProfil.m incelemesi); Zümre Z13 (hataAnalizi.m incelemesi)
  - **Yapıldı:** -
  - **Önce:** Ece E12, Dilruba D11, Ece E6, Dilruba D6, Dilruba D9, Ece E10, Zümre Z11, Zümre Z13
  - **Bitti sayılması için:** Test tablosu results/ içinde
  - **Bunu bekleyen:** Dilruba D13
- [ ] **Z14** · 3 Ocak · 3. bölgenin yorumu: nerede ve neden hata var?
  - **Durum:** ⛔ BEKLE, önce: Dilruba D13 (hata grafikleri)
  - **Yapıldı:** -
  - **Önce:** Dilruba D13
  - **Bitti sayılması için:** Bulgu ve olası neden ayrı yazıldı
  - **Bunu bekleyen:** Dilruba D17
- [ ] **Z15** · 3 Ocak · main.m'yi kendi bilgisayarında çalıştır
  - **Durum:** ⛔ BEKLE, önce: Ece E12 (main.m)
  - **Yapıldı:** -
  - **Önce:** Ece E12
  - **Bitti sayılması için:** Aynı sonuçlar çıktı
  - **Bunu bekleyen:** Zümre Z20
- [ ] **Z16** · 2 Ocak - 3 Ocak · Rapor: problem, bölme, ölçütler, referanslar, M3
  - **Durum:** ⛔ BEKLE, önce: Zümre Z9 (R1 ve R2 sonuçları); Zümre Z10 (modelSaatlik.m)
  - **Yapıldı:** -
  - **Önce:** Zümre Z9, Zümre Z10
  - **Bitti sayılması için:** Bölümler ortak dosyada
  - **Bunu bekleyen:** Zümre Z17
- [ ] **Z17** · 4 Ocak · Rapor: özet, sınırlar, sonuç; bölümleri birleştir
  - **Durum:** ⛔ BEKLE, önce: Zümre Z16 (rapor: problem, bölme, ölçütler, referanslar, M3); Ece E15 (rapor: M2 ve sonuçlar); Dilruba D17 (rapor: tartışma)
  - **Yapıldı:** -
  - **Önce:** Zümre Z16, Ece E15, Dilruba D17
  - **Bitti sayılması için:** Tek rapor dosyası
  - **Bunu bekleyen:** Ece E16, Dilruba D18, Zümre Z18
- [ ] **Z18** · 5 Ocak · Slaytlar: problem, bölme, ölçütler, M3; slaytları birleştir
  - **Durum:** ⛔ BEKLE, önce: Zümre Z17 (rapor: özet, sınırlar, sonuç)
  - **Yapıldı:** -
  - **Önce:** Zümre Z17
  - **Bitti sayılması için:** 8 dakikalık bölüm, tek dosya
  - **Bunu bekleyen:** Ece E18, Dilruba D20, Zümre Z19
- [ ] **Z19** · 5 Ocak · İki prova yap; birinde Dilruba'nın bölümünü anlat
  - **Durum:** ⛔ BEKLE, önce: Ece E17 (slaytlar); Dilruba D19 (slaytlar); Zümre Z18 (slaytlar)
  - **Yapıldı:** -
  - **Önce:** Ece E17, Dilruba D19, Zümre Z18
  - **Bitti sayılması için:** 30 dakikanın altında
  - **Bunu bekleyen:** Zümre Z20
- [ ] **Z20** · 5 Ocak · PROJE BİTTİ: rapor, kod ve sunumu istek tablosuyla karşılaştır
  - **Durum:** ⛔ BEKLE, önce: Ece E18 (iki prova); Dilruba D20 (iki prova); Zümre Z19 (iki prova); Ece E16 (rapor okuması); Dilruba D18 (rapor okuması); Dilruba D15 (main.m denemesi); Zümre Z15 (main.m denemesi)
  - **Yapıldı:** -
  - **Önce:** Ece E18, Dilruba D20, Zümre Z19, Ece E16, Dilruba D18, Dilruba D15, Zümre Z15
  - **Bitti sayılması için:** Teslim paketi hazır (Plan Bölüm 1.3)
  - **Bunu bekleyen:** Ece E19, Ece E20, Ece EB3, Dilruba DB3, Zümre ZB3, Ece EB4, Dilruba DB4, Zümre ZB4
- [ ] **Z21** · 8 Ocak · Sunum: 8 Ocak, 17:00-17:30, Ofis F-309; kapanış notunu yaz
  - **Durum:** ⛔ BEKLE, önce: Ece E20 (teslim)
  - **Yapıldı:** -
  - **Önce:** Ece E20
  - **Bitti sayılması için:** Sunum yapıldı, not depoda

### Bireysel çalışma: Zümre

- [ ] **ZB1** · 1 Ocak - 2 Ocak · Çalış: fonksiyon yazma (Fonksiyonlar s.4-9), mean, std (Fonk s.23)
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Bitti sayılması için:** RMSE fonksiyonunu bakmadan yazdım
- [ ] **ZB2** · 1 Ocak - 3 Ocak · Çalış: iç içe for ve if (Döngü s.12-22)
  - **Durum:** ▶ BAŞLA
  - **Yapıldı:** -
  - **Bitti sayılması için:** Ağırlık arama döngüsünü kâğıtta anlattım
- [ ] **ZB3** · 6 Ocak - 7 Ocak · Çalış: veriYukle, ozellikCikar, hataAnalizi kodlarını satır satır anlat
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Takılmadan anlattım
- [ ] **ZB4** · 7 Ocak · Çalış: MAE, RMSE, MAPE, R² ve olası hoca soruları
  - **Durum:** ⛔ BEKLE, önce: Zümre Z20 (proje bitiş kontrolü)
  - **Yapıldı:** -
  - **Önce:** Zümre Z20
  - **Bitti sayılması için:** Formülleri bakmadan yazdım
