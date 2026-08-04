# Flowgram → TestFlight: codesigning setup (full build, with extensions)

To build the **complete** app (with the Share extension and the Notification‑Service
extension, so notifications + sharing work) and ship it to TestFlight, you can't use
Xcode‑managed signing — it disables all extensions. You need real **App Store
provisioning profiles** for every bundle id, plus an **Apple Distribution**
certificate. This is a one‑time setup; after it, `./build_and_upload_testflight.sh`
does everything.

Team ID: **DCXKK5MK35**  ·  Base bundle id: **com.usefulapps.flowgram**

---

## Step 0 — Simplify first (strongly recommended)

The app currently also requires **SiriKit** and **iCloud** entitlements, which need
extra App‑ID capabilities and an iCloud container. To keep this setup small, turn
them off for now in `build-system/appstore-configuration.json`:

```json
"enable_siri": false,
"enable_icloud": false,
```

That leaves the main app needing only **Push Notifications + App Groups**.
(You can re‑enable them later once the basics work.)

---

## Step 1 — Create the App Group

developer.apple.com → Certificates, Identifiers & Profiles → **Identifiers** →
(top‑left dropdown) **App Groups** → **+** →
- Description: `Flowgram`
- Identifier: **`group.com.usefulapps.flowgram`**

---

## Step 2 — Register the 7 App IDs + capabilities

Identifiers → **App IDs** → create (or edit if it already exists) each of these,
**explicit** (not wildcard). Enable the listed capabilities and, for App Groups,
tick **`group.com.usefulapps.flowgram`**:

| # | Identifier (App ID)                          | Capabilities to enable            |
|---|----------------------------------------------|-----------------------------------|
| 1 | `com.usefulapps.flowgram`                    | Push Notifications, App Groups    |
| 2 | `com.usefulapps.flowgram.Share`              | App Groups                        |
| 3 | `com.usefulapps.flowgram.SiriIntents`        | App Groups                        |
| 4 | `com.usefulapps.flowgram.NotificationContent`| App Groups                        |
| 5 | `com.usefulapps.flowgram.NotificationService`| App Groups                        |
| 6 | `com.usefulapps.flowgram.Widget`             | App Groups                        |
| 7 | `com.usefulapps.flowgram.BroadcastUpload`    | App Groups                        |

(If you skipped Step 0, also enable **SiriKit** and **iCloud** — with an iCloud
container `iCloud.com.usefulapps.flowgram` — on App ID #1.)

---

## Step 3 — Apple Distribution certificate

If you don't already have one: Certificates → **+** → **Apple Distribution** →
follow the steps (upload a CSR from Keychain Access → *Certificate Assistant →
Request a Certificate from a CA*). Download it, **double‑click to install** into your
login keychain.

Then export it **with its private key** as a `.p12`:
Keychain Access → My Certificates → right‑click *Apple Distribution: …* →
**Export** → `.p12` (set a password if asked; can be empty).

---

## Step 4 — Create 7 App Store provisioning profiles

Profiles → **+** → **App Store** (under *Distribution*) → for **each** of the 7 App
IDs above:
- select the App ID,
- select your **Apple Distribution** certificate,
- name it anything (e.g. `Flowgram AppStore`, `Flowgram Share AppStore`, …),
- **Generate** → **Download**.

You'll end up with 7 `.mobileprovision` files.

---

## Step 5 — Put it all in one folder

Create this layout (default location the script expects is `~/flowgram-codesigning`):

```
~/flowgram-codesigning/
├── profiles/
│   ├── Flowgram_AppStore.mobileprovision
│   ├── Flowgram_Share_AppStore.mobileprovision
│   ├── … (all 7 — file names don't matter; the build reads each profile's bundle id)
│   └── Flowgram_BroadcastUpload_AppStore.mobileprovision
└── certs/
    └── distribution.p12
```

File names are irrelevant — the build inspects each profile and matches it to the
right target automatically. Just drop **all 7** profiles in `profiles/` and the
`.p12` in `certs/`.

> Also make sure the **distribution certificate is installed in your login keychain**
> (Step 3) — codesign signs from the keychain.

---

## Step 6 — Build + upload

```bash
cd ~/Flowgram-iOS
./build_and_upload_testflight.sh
```

(If you put the signing folder somewhere else:
`CODESIGN_DIR=/path/to/folder ./build_and_upload_testflight.sh`)

It builds the signed IPA (app + all extensions), validates, and uploads to
TestFlight via altool. Apple processes it in ~5–30 min, then it shows in
App Store Connect → TestFlight.

---

## Notes / troubleshooting

- **APNS cert on my.telegram.org must be production** ("Apple Push Services"),
  because TestFlight builds use the production APNS environment.
- `uses entitlements with the "…" key, but the profile does not have this key`
  → that capability is missing on the App ID; enable it (Step 2) and **re‑download**
  the profile.
- `No signing certificate "Apple Distribution"` → the `.p12` isn't in your login
  keychain (Step 3).
- Build number auto‑increases each run (unix time). Override with
  `BUILD_NUMBER=123 ./build_and_upload_testflight.sh` if needed.
- Want fewer profiles? You can remove unused extensions (Widget, BroadcastUpload,
  SiriIntents, NotificationContent) from the `extensions = select(...)` list in
  `Flowgram/BUILD` — but keep **Share** and **NotificationService** (those are what
  make sharing and notifications work). Tell me and I'll trim it for you.
```
