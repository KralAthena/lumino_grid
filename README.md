<div align="center">

# NeonFlow: Cyber Puzzle

**Neon temalı, akıcı bir Tetris deneyimi — Flutter ile geliştirildi**

[![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.10+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.x-00D1B2?style=for-the-badge)](https://riverpod.dev)

*Klasik blok puzzle oynanışı, siberpunk neon estetiği ve mobil için optimize edilmiş performans.*

</div>

---

## Özellikler

| Oynanış | Görsel & UX | Sistem |
|---------|-------------|--------|
| Klasik 10×20 Tetris tahtası | Neon glow arayüz | Yerel skor kaydı |
| 7 farklı tetromino | 5 unlock edilebilir tema | Coin ekonomisi |
| Seviye bazlı hız artışı | Pause / Game Over ekranları | Müzik & SFX ayarları |
| Satır silme & combo skoru | Dokunmatik kontroller | Haptic feedback |
| Hard drop & rotasyon | Level-up animasyonu | Tema mağazası |

## Ekran Görüntüleri

> Ekran görüntülerini `assets/screenshots/` klasörüne ekleyip buraya bağlayabilirsin.

```
assets/screenshots/
├── menu.png
├── gameplay.png
└── themes.png
```

## Kurulum

### Gereksinimler

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `3.10+`
- Android Studio / VS Code veya Cursor
- Android emülatör veya fiziksel cihaz

### Adımlar

```bash
git clone https://github.com/KULLANICI_ADIN/lumino_grid.git
cd lumino_grid
flutter pub get
flutter run
```

Release build (önerilen — gerçek performans için):

```bash
flutter run --release
```

APK oluşturma:

```bash
flutter build apk --release
```

## Kontroller

| Buton | Aksiyon |
|-------|---------|
| ◀ ▶ | Sola / sağa hareket |
| ↻ | 90° döndür |
| ▼ | Hard drop (anında düşür) |
| ⏸ | Duraklat |

## Skor Sistemi

| Satır | Temel Puan |
|-------|------------|
| 1 | 100 |
| 2 | 300 |
| 3 | 500 |
| 4 (Tetris) | 800 |

Puan, mevcut seviye ile çarpılır. Her seviyede düşüş hızı %5 artar.

**Coin ödülleri:** Her satır = 1 coin · Seviye atlama = 10 coin

## Temalar

| Tema | Fiyat |
|------|-------|
| Cyber Neon | Ücretsiz (varsayılan) |
| Retro Classic | 100 coin |
| Matrix Grid | 200 coin |
| Sunset Tech | 300 coin |
| Ocean Depths | 400 coin |

## Proje Yapısı

```
lib/
├── main.dart                 # Uygulama giriş noktası
├── models/                   # GameState, Piece, Tetromino, Theme
├── providers/                # Riverpod state yönetimi
├── screens/                  # Menü, oyun, ayarlar, tema mağazası
├── services/                 # Audio, storage, haptics
├── utils/                    # Sabitler ve tema verileri
└── widgets/                  # Tahta, HUD, overlay'ler
```

## Teknoloji Yığını

| Paket | Kullanım |
|-------|----------|
| `flutter_riverpod` | State management |
| `shared_preferences` | Yerel veri saklama |
| `audioplayers` | Müzik ve ses efektleri |
| `flutter_animate` | Level-up animasyonları |
| `in_app_purchase` | Gelecek IAP entegrasyonu |

## Performans

Oyun tahtası 200 ayrı widget yerine tek bir `CustomPainter` ile çizilir. Riverpod `select` ile gereksiz rebuild'ler önlenir, arka plan animasyonu statik tutulur.

## Ses Dosyaları

Aşağıdaki dosyaları `assets/audio/` altına ekleyebilirsin (yoksa oyun sessiz çalışır):

```
assets/audio/
├── music/background_loop.mp3
└── sfx/
    ├── drop.wav
    ├── rotate.wav
    ├── line_clear.wav
    └── level_up.wav
```

## Katkıda Bulunma

1. Fork'la
2. Feature branch aç (`git checkout -b feature/yeni-ozellik`)
3. Commit'le (`git commit -m 'Yeni özellik eklendi'`)
4. Push'la (`git push origin feature/yeni-ozellik`)
5. Pull Request aç

## Lisans

Bu proje MIT lisansı altında yayınlanabilir. Detaylar için `LICENSE` dosyasına bak.

---

<div align="center">

**NeonFlow** — *Drop. Rotate. Glow.*

Made with Flutter

</div>
