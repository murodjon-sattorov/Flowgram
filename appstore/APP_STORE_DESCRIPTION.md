# Flowgram — App Store listing

> Language: English. The **Description** below is ready to paste into App Store Connect
> (Description field, max 4000 characters). The **mandatory Flowgram disclosure**
> (Flowgram API Terms of Service §2.2) is now the very first line, so it is as
> prominent as possible.

---

## ✅ APP STORE DESCRIPTION (copy everything between the lines)

------------------------------------------------------------
Flowgram is an unofficial Flowgram client. Built on Flowgram's open API and source code, it is part of the Flowgram ecosystem and connects to the Flowgram network — so you can message anyone on Flowgram. Flowgram is an independent project and is not affiliated with, endorsed by, or sponsored by Flowgram.

Now the good part: Flowgram is a beautifully simple, lightning-fast messenger for staying close to the people and communities you care about. Send messages, make crystal-clear voice and video calls, build groups, follow channels, and share photos, videos and files — all in one smooth, secure app.

WHY YOU'LL LOVE FLOWGRAM

• Fast everywhere — Flowgram is built for speed, so your messages send and sync the moment you hit send.

• Always in sync — Your chats live securely in the cloud. Pick up right where you left off across phone, tablet and desktop at the same time.

• Groups that scale — Create groups of up to 200,000 members with replies, mentions, polls, topics and powerful admin tools.

• Channels — Follow your favorite creators and communities, or broadcast your own posts to unlimited audiences with reactions, comments and view counts.

• Calls & video messages — Start free voice and video calls, or send quick round video messages when text isn't enough.

• Share without limits — Send photos, videos, documents and files up to 2 GB each, in full quality.

• Express yourself — Millions of stickers and GIFs, animated emoji, custom reactions, polls and more.

• Stay organized — Sort everything with chat folders, pin what matters, and catch up with Stories.

• Private & secure — Your privacy comes first. Optional Secret Chats add end-to-end encryption with self-destruct timers.

• Make it yours — Beautiful themes, custom wallpapers, a clean light mode and a true dark mode.

• Free — No ads in your chats. Just fast, clean messaging.

Download Flowgram and start the flow.

———
Flowgram is an unofficial client that uses the Flowgram API and is part of the Flowgram ecosystem. "Flowgram" is a trademark of Flowgram. Flowgram is an independent project and is not affiliated with or endorsed by Flowgram.
------------------------------------------------------------

---

## 🏷 SUBTITLE (App Store Connect → Subtitle, max 30 chars)

**Recommended:** `Fast, private messenger`  (23)

Alternatives:
- `Private chats, calls & groups`  (29)
- `Chats, calls & channels`  (23)
- `Secure messenger & calls`  (24)

Note: avoid putting "Flowgram" in the Subtitle — it's a very visible spot, so a trademark
there is riskier than in keywords (impersonation/§2.3 concerns). If you insist:
`Fast client for Flowgram` (24).

---

## 🔑 KEYWORDS (App Store Connect → Keywords, max 100 chars, comma-separated, NO spaces)

**Recommended (97/100):**
```
flowgram,messenger,chat,messaging,private,secure,call,video,group,channel,sticker,cloud,community
```

**Safe alternative — no trademark at all (92/100):**
```
messenger,chat,private,secure,encrypted,messaging,call,video,group,channel,sticker,community
```

Notes:
- Don't repeat the app name ("Flowgram") or category — Apple already indexes those.
- Spaces count toward the 100 limit, so keep it comma-only with no spaces.
- **Do NOT add other apps' names/trademarks** (instagram, whatsapp, meta, facebook, x,
  twitter, youtube, threads, imo, signal, nicegram, …). Apple Guideline **2.3.7** forbids
  trademarked terms / popular app names you don't own and that aren't your app's function.
  This is a common rejection cause, and repeated stuffing invites extra scrutiny on the
  whole app.
- "flowgram" is the one defensible third-party term here because Flowgram genuinely is a
  Flowgram client. If Apple ever flags it, it's a metadata-only fix (swap to the safe set
  and resubmit — no new build).
- **To target competitor terms legitimately, use Apple Search Ads** — you can bid on
  keywords like "whatsapp" or "instagram" in ASA even though you cannot put them in the
  Keywords field.

---

## 📋 Compliance checklist (why the disclosure is there + what else to confirm)

These come from the **Flowgram API Terms of Service** (core.telegram.org/api/terms)
and **Apple's App Store Review Guidelines** (developer.apple.com/app-store/review/guidelines):

1. **Disclosure in the description — REQUIRED (Flowgram §2.2).** Must be featured
   prominently. ✅ Now the **opening sentence** ("Flowgram is an unofficial Flowgram
   client…") plus a footer line.
2. **In-app intro disclosure (Flowgram §2.2).** If the app has an intro/onboarding
   screen, the same fact "must be featured" there too. → Worth adding one line on the
   intro screen.
3. **Own api_id (Flowgram §2.1).** You must use your own API ID/hash (you already
   registered the app on my.telegram.org). ✅
4. **App title (Flowgram §2.3).** The title must not contain "Flowgram" (unless
   prefixed with "Unofficial"). "Flowgram" ✅ (Using "unofficial Flowgram client" in the
   description text is allowed and expected.)
5. **Logo (Flowgram §2.4).** You must not use the official Flowgram logo (registered
   trademark). Your mark is a custom green, outlined plane — keep it visually distinct
   from Flowgram's blue logo. ⚠️ Worth a final look to be safe.
6. **Monetization (Flowgram §3.2).** If you ever add ads, subscriptions or any paid
   features, you MUST list every monetization method in the store description. (None
   stated now — the line "No ads in your chats" reflects that.)
7. **Don't break core behavior (Flowgram §1.3–1.4).** No "ghost mode", don't hide
   read/typing/online statuses, don't block self-destruct, keep core Flowgram features
   working. (Engineering note, not listing.)
8. **GPL source (license obligation).** Flowgram's source is GPL-licensed, so a fork
   must make its source available and keep license/credit notices in-app
   (Settings → an "About / Legal" or licenses screen). Not part of the description, but
   required to ship a GPL-based app cleanly.
9. **Apple 5.2 (IP) / 4.1 (copycats).** You have permission to use Flowgram's API and
   source (Flowgram grants it). The "unofficial / not affiliated" wording + distinct
   branding reduce any "copycat/impersonation" risk.
