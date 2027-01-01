# Enerji Tüketimi Tahmini

Fas'ın Tetouan şehrinin üç bölgesi için saatlik elektrik tüketimini MATLAB ile tahmin eden CEN319 dersi final projesi.

**Durum:** Veri okuma, ön işleme, özellikler, veri bölme, hata ölçütleri, referans tahminler, dört denetim ve M2 modeli (`modelDegisim.m`) hazır. Sırada M1 (`modelProfil.m`) ve M3 (`modelSaatlik.m`) var. Güncel işler: [YAPILACAKLAR.md](YAPILACAKLAR.md)

## Amaç

Geçmiş tüketimi kullanarak bir sonraki saatin tüketimini tahmin etmek, modelleri karşılaştırmak ve hataların nerede, neden oluştuğunu yorumlamak.

## Ekip

| Üye | Kod | Model |
|---|---|---|
| Ece İrem ŞAŞ | `veriYukle`, `onIsle`, `modelDegisim`, `main` | M2 |
| Dilruba TAN | `ozellikCikar`, `kesifGrafik`, `modelProfil`, `hataAnalizi` | M1 |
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

Ölçütler: MAE, RMSE, MAPE ve R². Sonuçlar kod tamamlanınca buraya eklenecek.

## Klasör yapısı

```text
README.md
Proje_Plani.pdf      proje planı
data/raw/            UCI'den inen özgün CSV
YAPILACAKLAR.md      kim, neyi, ne zaman yapacak
*.m                  MATLAB kodları (yazılıyor)
results/             koddan üretilen tablo ve grafikler
rapor/               rapor bölümleri (Word)
```

## Kurulum

MATLAB R2020a veya daha yeni bir sürüm gerekir.

```bash
git clone https://github.com/eceiremsas/Enerji-Tuketim-Tahmini.git
```

Kod tamamlandığında bütün adımlar `main.m` ile çalışacak.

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
| `ozellik/ana-program` | `main.m`, `kontroller.m` | Ece, ortak |
| `belge/readme` | `README.md`, `Proje_Plani.pdf` | Ortak |
| `belge/yapilacaklar` | `YAPILACAKLAR.md` | Ortak |
| `belge/rapor` | `rapor/`, her üyenin bölümü ayrı dosya | Ortak |
| `belge/sunum` | Sunum | Ortak |

## Kaynaklar

1. Salam, A., El Hibaoui, A. (2018). *Power Consumption of Tetouan City* [Veri seti]. UCI Machine Learning Repository. https://doi.org/10.24432/C5B034
2. da Silva, D. G., Meneses, A. A. M. (2023). *Preliminary studies: Comparing LSTM and BLSTM Deep Neural Networks for Power Consumption Prediction*. arXiv:2305.16546. https://arxiv.org/abs/2305.16546
