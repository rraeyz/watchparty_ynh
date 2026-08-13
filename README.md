# WatchParty for YunoHost

[rraeyz/watchparty](https://github.com/rraeyz/watchparty) projesinin YunoHost paketi.

> Kaynak proje [howardchung/watchparty](https://github.com/howardchung/watchparty)
> fork'udur (MIT lisansı). Tüm hakları orijinal yazarlarına aittir.

## Kurulum

YunoHost admin panelinden → Uygulamalar → Özel uygulama kur → şu adresi gir:

```
https://github.com/rraeyz/watchparty_ynh
```

Veya komut satırından:

```bash
sudo yunohost app install https://github.com/rraeyz/watchparty_ynh \
  --args "domain=watch.rraeyz.me&youtube_api_key="
```

## Özellikler

- Herhangi bir sitede senkron izleme (ekran paylaşımı ile — Netflix dahil)
- YouTube, mp4, m3u8 (HLS), magnet linkleri için native senkron oynatma
- Metin sohbeti
- Sesli/görüntülü görüşme (WebRTC)
- Oda başına ayrı izleme oturumu

## Notlar

- Kurulum sırasında kaynak kod GitHub'dan `git clone` ile çekilir ve Docker ile
  build edilir. İlk kurulum 5-10 dakika sürebilir.
- Firebase girişi devre dışıdır (`VITE_FIREBASE_CONFIG` boş) — hesap açmadan
  tüm özellikler kullanılabilir.
- YouTube arama opsiyoneldir; kurulumda YouTube Data API v3 anahtarı girilirse
  aktif olur. Boş bırakılırsa arama çalışmaz ama YouTube linki elle yapıştırılarak
  senkron izlenebilir.
- Sanal tarayıcı (Neko/vbrowser) özelliği bu pakette aktif değildir — küçük
  sunucularda gereksiz yük oluşturur. Ekran paylaşımı zaten her site için çalışır.

## Güncelleme

```bash
sudo yunohost app upgrade watchparty
```

Kaynak kod deposundaki (`rraeyz/watchparty`) son commit'i çeker ve yeniden build eder.

## Kaldırma

```bash
sudo yunohost app remove watchparty
```
