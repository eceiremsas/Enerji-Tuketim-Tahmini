# Enerji Tüketimi Tahmini

Fas'ın Tetouan şehrinin üç bölgesi için saatlik elektrik tüketimini MATLAB ile tahmin eden CEN319 dersi final projesi.

**Durum:** Veri okuma, ön işleme, özellikler, veri bölme, hata ölçütleri, referans tahminler, dört denetim, üç model, keşif grafikleri, hata analizi kodu ve `main.m` hazır. Modeller doğrulama verisinde karşılaştırıldı ve M2 seçildi. Test bir kez yapıldı, M2 üç bölgede de iki referansı geçti. Hata grafikleri ve üç bölgenin yorumu hazır. Sırada raporun tartışma bölümü, bölümlerin birleştirilmesi ve kalan slaytlar var. Güncel işler: [YAPILACAKLAR.md](YAPILACAKLAR.md)

## Amaç

Geçmiş tüketimi kullanarak bir sonraki saatin tüketimini tahmin etmek, modelleri karşılaştırmak ve hataların nerede, neden oluştuğunu yorumlamak.

## Ekip

| Üye | Kod | Model |
|---|---|---|
| Ece İrem ŞAŞ | `veriYukle`, `onIsle`, `modelDegisim`, `modelKarsilastir`, `main` | M2 |
| Dilruba TAN | `ozellikCikar`, `kesifGrafik`, `modelProfil`, `hataAnalizi`, `ozellikKatkisi` | M1 |
| Zümre UYKUN | `veriBol`, `referansTahmin`, `modelSaatlik`, `performansHesapla` | M3 |

`kontroller.m` ortaktır. `enerjiGUI.m` (Zümre) isteğe bağlı bonus arayüzdür. Rapor ve sunum da üçe bölünür.

## Veri seti

[Power Consumption of Tetouan City](https://doi.org/10.24432/C5B034), UCI Machine Learning Repository, CC BY 4.0.

- Dosya: `data/raw/Tetuan City power consumption.csv`
- 1 Ocak 2017 00:00 - 30 Aralık 2017 23:50 arası, on dakikada bir ölçüm
- 52.416 kayıt, 9 sütun; eksik veya tekrar eden kayıt yok
- Sütunlar: tarih ve saat, sıcaklık, nem, rüzgâr hızı, iki difüz ışınım değeri, üç bölgenin tüketimi
- Tüketim birimi kW. UCI sayfasında birim yazmadığı için bu bilgi [2] numaralı kaynaktan alındı.

Ham veri dosyası değiştirilmez. Projede yapay veri kullanılmaz.

## Yöntem

1. Kayıtlar denetlenir ve saatlik ortalamaya çevrilir (8.736 saat).
2. Takvim ve geçmiş tüketim özellikleri çıkarılır.
3. Veri zaman sırasıyla bölünür: %70 eğitim, %15 doğrulama, %15 test.
4. Modeller doğrulama verisinde karşılaştırılır.
5. Seçilen model test verisinde yalnızca bir kez çalıştırılır.

| Kod | Model | Tahmin |
|---|---|---|
| R1 | Referans | Önceki saatin tüketimi |
| R2 | Referans | Dün aynı saatin tüketimi |
| M1 | Ortalama profil | Aynı gün türü ve saatin eğitim ortalaması |
| M2 | Değişim modeli | Önceki saat + dünkü ve geçen haftaki artışın ağırlıklı payı |
| M3 | Saate göre değişim | M2 ile aynı, ağırlıklar günün her saati için ayrı |

Ölçütler: MAE, RMSE, MAPE ve R².

## Model seçimi

Doğrulama verisindeki RMSE değerleri (kW). Test verisi bu seçimde kullanılmadı. Dört ölçütün hepsi: `results/dogrulama_sonuclari.csv`

| Bölge | R1 | R2 | M1 | M2 | M3 |
|---|---|---|---|---|---|
| 1 | 2.722,8 | 1.630,7 | 2.962,0 | 682,4 | 677,1 |
| 2 | 1.788,0 | 1.921,1 | 2.511,4 | 491,9 | 491,2 |
| 3 | 1.394,0 | 817,7 | 7.028,0 | 389,8 | 402,7 |
| Ortalama | 1.968,2 | 1.456,5 | 4.167,1 | **521,4** | 523,7 |

**Seçilen model: M2.** Üç bölgede de aynı model kullanılır, ağırlıkları her bölge için ayrı öğrenilir.

- Ortalama RMSE'si en küçük olan modeldir ve her bölgede iki referansı da geçer.
- M3, 1. ve 2. bölgede yüzde birden az farkla öndedir; 3. bölgede M2'nin hatası yaklaşık yüzde 3 daha düşüktür.
- M2'nin 2, M3'ün 48 ağırlığı vardır. Sonuçlar bu kadar yakınken daha basit olanı açıklamak da kolaydır.

## Test sonucu

Model seçildikten sonra test verisinde bir kez ölçüldü. RMSE değerleri (kW):

| Bölge | R1 | R2 | M1 | M2 | M3 |
|---|---|---|---|---|---|
| 1 | 2.300,1 | 1.434,9 | 4.771,4 | **570,9** | 604,8 |
| 2 | 2.021,4 | 1.703,8 | 3.947,2 | **496,4** | 534,1 |
| 3 | 1.338,8 | 1.315,9 | 8.673,4 | **519,2** | 523,2 |
| Ortalama | 1.886,8 | 1.484,9 | 5.797,3 | **528,8** | 554,1 |

M2'nin hatası, iki referansın iyisinden bölge sırasıyla %60,2, %70,9 ve %60,5 daha düşüktür. Başarı ölçütü üç bölgede de sağlandı. Dört ölçütün hepsi: `results/test_sonuclari.csv`

## Klasör yapısı

```text
README.md
Proje_Plani.pdf      proje planı
data/raw/            UCI'den inen özgün CSV
YAPILACAKLAR.md      kim, neyi, ne zaman yapacak
*.m                  MATLAB kodları
results/             koddan üretilen tablo ve grafikler
rapor/               rapor bölümleri (Word)
sunum/               sunum slaytları (PowerPoint)
```

## Kurulum

MATLAB R2020a veya daha yeni bir sürüm gerekir.

```bash
git clone https://github.com/eceiremsas/Enerji-Tuketim-Tahmini.git
```

## Çalıştırma

MATLAB'da proje klasöründeyken `main` yazın. Veri okuma, denetimler, keşif grafikleri, özellik katkısı, model seçimi, test ve hata analizi sırayla çalışır; tablo ve grafikler `results/` klasörüne yazılır. Yaklaşık iki dakika sürer.

Model seçilene kadar test bölümü kapalıydı (`main.m` içinde `testCalistir = 0`). Seçimden sonra açıldı; artık `main` aynı test sonucunu yeniden üretir. Bu sonuca bakılarak model veya ağırlık değiştirilmedi.

Arayüzü açmak için MATLAB'da proje klasöründeyken `enerjiGUI` yazın. Bölge, yöntem, dönem ve hafta seçilir; gerçek tüketim, tahmin ve hata çizilir.

## Çalışma düzeni

- Her değişiklik ilgili dala push'lanır, gerçek veriyle denendikten sonra beklemeden `main` dalına pull request ile alınır.
- Kodu yazmayan bir üye `main`'deki kodu çalıştırıp inceler. Çıkan sorun aynı dalda düzeltilip yeniden birleştirilir.
- Yalnızca derste işlenen komut ve yöntemler kullanılır. Her fonksiyonun başına ders notu dayanağı yazılır. Tek istisna, bonus arayüz `enerjiGUI.m` dosyasındaki arayüz komutlarıdır.

## Dallar

Her dal tek bir iş paketidir ve güncel `main` dalından açılır. Bir dal, o işin ilk değişikliğiyle birlikte açılır; bu yüzden tablodaki dalların bir kısmı henüz görünmeyebilir. Birleşen dallar silinmez.

| Dal | İçindekiler | Sorumlu |
|---|---|---|
| `main` | Çalışan son hâl | Ekip |
| `ozellik/veri-yukle` | `veriYukle.m` | Ece |
| `ozellik/on-isleme` | `onIsle.m` | Ece |
| `ozellik/ozellik-cikarma` | `ozellikCikar.m` | Dilruba |
| `ozellik/veri-bolme` | `veriBol.m` | Zümre |
| `ozellik/kesif-grafikleri` | `kesifGrafik.m` | Dilruba |
| `ozellik/olcut-ve-referans` | `performansHesapla.m`, `referansTahmin.m` | Zümre |
| `ozellik/model-m1` | `modelProfil.m` | Dilruba |
| `ozellik/model-m2` | `modelDegisim.m` | Ece |
| `ozellik/model-m3` | `modelSaatlik.m` | Zümre |
| `ozellik/hata-analizi` | `hataAnalizi.m` | Dilruba |
| `ozellik/arayuz` | `enerjiGUI.m` (bonus) | Zümre |
| `ozellik/ana-program` | `main.m`, `modelKarsilastir.m`, `kontroller.m` | Ece, ortak |
| `belge/readme` | `README.md`, `Proje_Plani.pdf` | Ortak |
| `belge/yapilacaklar` | `YAPILACAKLAR.md` | Ortak |
| `belge/rapor` | `rapor/`, her üyenin bölümü ayrı dosya | Ortak |
| `belge/sunum` | `sunum/`, her üyenin slaytları ayrı dosya | Ortak |

## Kaynaklar

1. Salam, A., El Hibaoui, A. (2018). *Power Consumption of Tetouan City* [Veri seti]. UCI Machine Learning Repository. https://doi.org/10.24432/C5B034
2. da Silva, D. G., Meneses, A. A. M. (2023). *Preliminary studies: Comparing LSTM and BLSTM Deep Neural Networks for Power Consumption Prediction*. arXiv:2305.16546. https://arxiv.org/abs/2305.16546
