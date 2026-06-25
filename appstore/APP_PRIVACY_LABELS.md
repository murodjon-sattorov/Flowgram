# Flowgram — App Privacy (Data Collection) answers

Based on the code (no third-party analytics/ads/trackers, no IDFA — App Center is disabled
in App Store builds) and on Telegram's official "Apple Privacy Labels Explained"
(https://telegram.org/apple_privacy), since Flowgram uses the same Telegram backend.

## Q1 — "Do you or your third-party partners collect data from this app?"
**→ Yes, we collect data from this app.**
(The app transmits your phone number, contacts, and messages/media to the Telegram network,
where they're stored — that counts as "collect".)

## Global rule for EVERY data type below
- **Used to track you?** → **NO** (no ads, no cross-app/website tracking, no IDFA).
- **Linked to the user's identity?** → **YES** (everything is tied to your account / phone).
- **Purposes** → tick **App Functionality** only. (Do NOT tick Advertising, Analytics, or
  Product Personalization.)

So when finished, everything lands under **"Data Linked to You"** and **"Not Used to Track You."**

## Data types to mark as COLLECTED

1. **Contact Info** → Name, Phone Number
   (Phone number is the account identifier; display name is user-chosen.)
2. **Contacts** → Contacts
   (Only if the user opts in to contact sync; the capability exists, so declare it.)
3. **User Content** → Emails or Text Messages (= your messages), Photos or Videos, Audio Data
   (Cloud chats/media stored on Telegram servers; calls/voice messages = audio.)
4. **Identifiers** → User ID
   (Each account needs an ID; linked to the phone number.)
5. **Location** → Precise Location
   (Only when you choose to share your location in a chat. Off by default.)

## Optional / borderline (match Telegram if these remain reachable)
6. **Purchases** → Purchase History
   (Only because a bot may send a receipt that is stored as a message in a cloud chat.
   Include it if bot payments remain reachable; otherwise you may omit.)
7. **Financial Info** → omit. Telegram states this is irrelevant — card details go to the
   payment provider and are never sent to Telegram or the developer. Only include if your
   build still exposes bot card payments and you want to mirror Telegram exactly.

> All of the above: Linked = Yes, Tracking = No, Purpose = App Functionality.

## NOT collected (do not tick)
- Health & Fitness, Financial Info (card), Browsing History, Search History, Sensitive Info,
  Diagnostics/Crash data (App Center is OFF in App Store builds), Usage Data / Analytics,
  Advertising Data. None of these are collected by Flowgram.
