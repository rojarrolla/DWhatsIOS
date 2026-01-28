# DWhats! App Icon – Specs for iOS

## Format & technical

- **Format:** PNG, 32-bit (with alpha if you use rounded corners only in the asset; iOS applies mask).
- **Size:** **1024×1024 px** (single asset for App Store and all devices on iOS 11+).
- **Color space:** sRGB.
- **No transparency:** Apple recommends a fully opaque icon; the system applies the rounded mask.

## Visual (to match Android / splash)

- **Background:** Same green as the app (**BrandGreen** ≈ `#25D366`), solid fill.
- **Logo:** The “D! Whats” mark:
  - **“D!”** on top line: bold, white, large (e.g. ~40–50% of icon height).
  - **“Whats”** below: white, slightly smaller.
  - Optional: very subtle darker green or soft shadow so the white text reads well.
- **Shape:** Design as a **square 1024×1024**; iOS will apply the standard rounded-rectangle (squircle) mask. Do not draw your own rounded corners or squircle in the file.
- **Safe area:** Keep important content (text/logo) within the central ~80% so it doesn’t get clipped on different devices.

## Where to put the file

- In Xcode: **Assets.xcassets → AppIcon**.
- Replace or add the **1024×1024** image in the AppIcon set (Xcode will use it for all required sizes).

## Quick reference

| Item        | Value                    |
|------------|---------------------------|
| Size       | 1024×1024 px             |
| Format     | PNG, sRGB                 |
| Background | Green #25D366 (BrandGreen)|
| Content    | “D!” + “Whats” in white   |
| Shape      | Square; iOS applies mask  |
