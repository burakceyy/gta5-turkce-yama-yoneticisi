# GTA 5 Enhanced Türkçe Yama Yöneticisi

GTA 5 Enhanced için Türkçe yamayı tek tıkla açıp kapatan Windows bat scripti.

## Özellikler

- Yama kurulu değilse [gtatr.com](https://gtatr.com/indir/gtatr-universal-turkce-yama/) adresinden otomatik indirir (yalnızca ilk açılışta sorar)
- **Türkçe Yama Açma (Tek Oyunculu):** `args.txt` ve `xinput1_4.dll` dosyalarını oyun klasörüne taşır
- **Türkçe Yama Kapatma (GTA Online):** Bu dosyaları oyun klasöründen depoya geri taşır
- Dosyalar kopyalanmaz, sadece taşınır; her zaman tek yerde durur
- Renkli menü ve anlık yama durumu (AÇIK / KAPALI)
- Ayarlar depo klasöründeki `yama-ayar.ini` dosyasında saklanır

## Kurulum ve Kullanım

1. [Releases](../../releases) sayfasından veya depodan `gta5_turkce_yama.bat` dosyasını indirin.
2. Çalıştırın ve ekrandaki adımları izleyin:
   - Yama kurulu mu? (değilse otomatik indirilir)
   - GTA 5 Enhanced oyun klasörü
   - Yama dosyalarının saklanacağı depo klasörü
3. Menüden yamayı açın veya kapatın.

## Depo Klasörü Yapısı

```
Depo klasörünüz\
├── yama-ayar.ini
├── TR_Yama_Dosyalari\   <- args.txt ve xinput1_4.dll burada durur
└── Indirilenler\        <- indirilen orijinal yama dosyası
```

## Notlar

- Windows 10/11 gerekir (renkler için).
- Oyun `Program Files` gibi korumalı bir klasördeyse scripte sağ tıklayıp **Yönetici olarak çalıştır** deyin.
- Yamayı yeniden indirmek için depo klasöründeki `yama-ayar.ini` dosyasını silin.
- Yamanın kendisi bu depoda **yer almaz**, gtatr.com'dan indirilir. Yama ve hakları ilgili yapımcılara aittir.
- Bu proje resmi değildir ve Rockstar Games veya GTATR ile bağlantılı değildir.
- Yama dosyalarını açık bırakıp GTA Online'a girmek hesap risklerine yol açabilir; online oynamadan önce yamayı kapatın.

## Lisans

MIT, ayrıntılar için `LICENSE` dosyasına bakın.
