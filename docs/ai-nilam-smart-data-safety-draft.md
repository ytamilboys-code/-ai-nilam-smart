# AI Nilam Smart — Google Play Data Safety Draft

Status: local working draft only. Do not submit these answers until the resolved dependency graph and final ad configuration are verified.

## App-owned behavior verified in source

- No account creation, login, contacts, call logs, microphone, camera, GPS/location permission, or government-portal credentials.
- Calculator and unit-converter inputs are local session values.
- `google_mobile_ads: ^5.2.0` is initialized and used for banner, interstitial, and rewarded ads.
- Android manifest declares `com.google.android.gms.permission.AD_ID` and Internet access.
- No Firebase or custom analytics/backend code is present in this source tree.

## SDK data to reconcile in Play Console

Google's Mobile Ads disclosure says the SDK may automatically collect and share:

| Data category to review | Collection/sharing draft | Purpose to review | Notes |
|---|---|---|---|
| IP address / general location derived from IP | Yes / Yes | Advertising, analytics, fraud prevention | Confirm Play's exact location-data mapping for the resolved SDK. |
| App interactions | Yes / Yes | Advertising, analytics, fraud prevention | Includes app launch, taps, and video views. |
| Diagnostics/performance | Yes / Yes | Advertising, analytics, fraud prevention | Includes SDK/app performance diagnostics. |
| Device or account identifiers | Yes / Yes when available | Advertising, analytics, fraud prevention | Includes Android advertising ID and app set ID; manifest includes `AD_ID`. |

For each applicable type, confirm the Play form's answers for encryption in transit, deletion request handling, optional/required collection, and whether the data is used for advertising. The app has no user account or stored user data, so it cannot claim account-based deletion.

## Items not indicated by this source

Calculator inputs, land-unit results, and official-source URLs are not sent to an app-owned backend. No health, financial, authentication, precise-location, contacts, or media-processing feature is present.

## Required final checks

1. Run `flutter pub get` and record the resolved `google_mobile_ads` and Android ads SDK versions.
2. Inspect the final AAB manifest and dependency graph for added SDKs or permissions.
3. Check whether mediation adapters or other ad settings add data categories.
4. Complete the Play Data safety form from verified evidence only.
5. Review EEA/UK/Switzerland consent requirements; the current source does not integrate UMP consent flow.

Reference: https://developers.google.com/admob/android/privacy/play-data-disclosure
