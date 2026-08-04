# Telegram → Flowgram rebrand

Branch: `rebrand/flowgram` (4 commits on top of `master`).

## Nima o'zgardi

| | Soni |
|---|---|
| O'zgargan fayllar (matn) | 3025 |
| Almashtirishlar | ~24 200 |
| Nomi o'zgargan papkalar | 24 |
| Nomi o'zgargan fayllar | 119 |
| Telegram nomli yo'l qoldi | 0 |

Case saqlangan holda: `Telegram → Flowgram`, `telegram → flowgram`, `TELEGRAM → FLOWGRAM`.

Qamrov: Swift/ObjC/C class va tur nomlari, `import`lar, modul nomlari, Bazel
target va label'lari, `BUILD`/`.bzl`/`Package.swift`, Info.plist, asset katalog
nomlari, `Make.py` va build skriptlari, UI matnlari, hujjatlar.

Asosiy papka o'zgarishlari:

- `Telegram/` → `Flowgram/` (`Telegram-iOS/` → `Flowgram-iOS/`)
- `submodules/Telegram*` → `submodules/Flowgram*` (Core, UI, Api, Voip, CallsUI,
  PresentationData, Intents, Notices, Permissions, Audio, …)
- `TelegramEngine/` → `FlowgramEngine/`, `SyncCore_Telegram*` → `SyncCore_Flowgram*`
- Bazel `--define` nomlari: `telegram_bundle_id` → `flowgram_bundle_id` va h.k.

## Ataylab o'zgarmagan (serverga/imzoga bog'liq)

| Nima | Sabab |
|---|---|
| `telegram.org`, `t.me`, `telegram.me`, `telegram.dog`, `telegra.ph`, `*@telegram.org` | API va havolalar |
| `org.telegram.telegramStars.*`, `org.telegram.telegramPremium.*` | App Store IAP product ID |
| `org.telegram.*` UTI / activity type'lari | OS bilan ro'yxatdan o'tgan |
| `ph.telegra.Telegraph*` | rasmiy bundle ID taqqoslashi (`Flowgram/BUILD`) |
| `telegram_channel`, `telegram_chat`, `telegram_theme`, `telegram_background`, `telegram_antispam_*`, … | serverdan keladigan webpage type / deep-link / appconfig qiymatlari |
| `telegrampassport`, `telegram-contacts`, `private.telegramtext` | URL scheme / UTI |
| `Localizable.strings` **kalitlari** (40 ta) va ulardan generatsiya qilinadigan Swift identifikatorlari (`Contacts_InviteToTelegram` va h.k.) | langpack kalitlari serverdan yuklanadi — o'zgarsa tarjimalar buziladi |
| `.mobileprovision`, `.cer` | binar imzo materiallari |
| `third-party/` | vendor qilingan tashqi kod (TDLib, boringssl, webrtc, …) |

Localizable.strings **qiymatlari** o'zgartirildi ("Invite to Telegram" →
"Invite to Flowgram"). Faqat kalitlar saqlab qolindi.

## E'tibor berish kerak

- **Env o'zgaruvchilari.** `TELEGRAM_CODESIGNING_GIT_PASSWORD` →
  `FLOWGRAM_CODESIGNING_GIT_PASSWORD`. `Make.py` eski nomni ham qabul qiladi, shuning
  uchun `~/.zshrc` ni o'zgartirish shart emas. CI skriptlaridagi boshqa
  `FLOWGRAM_*` nomlari (`FLOWGRAM_BAZEL_CACHE_HOST` va h.k.) fallback'siz.
- **Local ma'lumot yo'li.** `<appGroup>/telegram-data` → `<appGroup>/flowgram-data`.
  Mavjud o'rnatmalarda eski papka o'chib, ma'lumot qayta yuklanadi.
- **Keychain kaliti.** `telegramApplicationSecretKey_v3` → `flowgram...`. Bu ham
  mavjud o'rnatmalarni qayta login qilishga majbur qiladi.
- **Watch app.** `Flowgram/WatchApp/` snapshot ham o'zgartirildi. Keyingi
  `tgwatch/tools/export-sources.sh` sync'i buni qaytarib yuboradi — `tgwatch`
  repo'sida ham xuddi shu rename qilish kerak.
- **Postbox tur nomlari** o'zgargani uchun lokal baza sxemasi mos kelmaydi —
  toza o'rnatish tavsiya etiladi.

## Statik tekshiruv natijasi

- Bazel label'lari: barcha `//submodules/Flowgram*:...` hal bo'ladi (faqat
  `third-party` va `//conditions:default` kabi soxta label'lar chetlab o'tildi).
- Swift `import` ↔ Bazel target: mos kelmagani yo'q.
- `bundleImageName:` ↔ `.xcassets`: yetishmaydigan asset yo'q.
- `GenerateStrings.py` ishga tushirilib tekshirildi: generatsiya qilingan
  identifikatorlar Swift'dagi chaqiruvlarga aynan mos.

To'liq Bazel build hali ishga tushirilmagan (Xcode kerak, u faqat sizning
Mac'ingizda).
