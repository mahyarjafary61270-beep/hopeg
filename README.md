<div align="center">

<img src="assets/icon/phoenix_icon_512.png" alt="Phoenix VPN Logo" width="140" />

# 🔥 Phoenix VPN (فونیکس وی‌پی‌ان)

**Built by Mahyar (ساخته‌شده توسط مهیار)**

Modern, lightweight, glassmorphic gaming VPN client for **Windows x64** — powered by the open-source [`armanlife/arman-vpn-client`](https://github.com/armanlife/arman-vpn-client) core with a built-in **randomized active account pool** and zero manual login required.

![Platform](https://img.shields.io/badge/Platform-Windows%20x64-FF6B1A?style=for-the-badge&logo=windows)
![Theme](https://img.shields.io/badge/Theme-Fiery%20Phoenix-E62E2D?style=for-the-badge)
![Languages](https://img.shields.io/badge/Language-FA%20%7C%20EN-FFB830?style=for-the-badge)
![Build](https://img.shields.io/badge/Build-GitHub%20Actions-181717?style=for-the-badge&logo=github)
![License](https://img.shields.io/badge/License-GPL--3.0-22E58B?style=for-the-badge)

[English](#-english) • [فارسی](#-فارسی)

</div>

---

## 🇬🇧 English

### ✨ Features
- **Fiery Phoenix Gaming UI**: Deep obsidian background with glowing orange, crimson, and gold glassmorphism cards, blur layers, and smooth animations.
- **Zero-Login Experience**: The manual *Add Account* tab is completely removed — users simply open Phoenix VPN and click **Connect**.
- **Randomized Active Node Pool**: Pre-configured Firefox Accounts are bundled securely at build time via GitHub Secrets (`PHOENIX_ACCOUNTS_ZIP_B64`). On each connection, the Go core uses `crypto/rand` to randomly select an active account with remaining monthly quota so traffic is balanced across the pool.
- **Dual Windows x64 Builds**: GitHub Actions automatically produces both:
  - `Phoenix-VPN-vX.Y.Z-Setup-x64.exe` (Bilingual English/Persian installer)
  - `Phoenix-VPN-vX.Y.Z-Portable-x64.zip` (No-install portable package)
- **Bilingual UI**: Persian (RTL, default) and English (LTR) with one-click toggle.
- **Android Ready Architecture**: Flutter UI components and Go pool logic can be reused when building the Android version later.

### 🚀 How to Build `.exe` on GitHub Actions
1. Create a public GitHub repository (e.g. `phoenix-vpn`) and upload these files.
2. Export your pre-configured Firefox Accounts backup ZIP from the upstream app (`Accounts → Save a backup`).
3. Encode the backup ZIP as Base64 on your PC:
   - **Windows (PowerShell)**:
     ```powershell
     [Convert]::ToBase64String([IO.File]::ReadAllBytes("backup.zip")) | Set-Clipboard
     ```
   - **Linux / macOS**:
     ```bash
     base64 -w 0 backup.zip
     ```
4. In your GitHub repo go to **Settings → Secrets and variables → Actions → New repository secret**:
   - Name: `PHOENIX_ACCOUNTS_ZIP_B64`
   - Value: *(paste the Base64 string)*
5. Go to **Actions → Build Phoenix VPN (Windows x64) → Run workflow**.
6. Download `Phoenix-VPN-v1.0.0-Setup-x64.exe` and `Phoenix-VPN-v1.0.0-Portable-x64.zip` from the run **Artifacts**!
   - *(Tip: pushing a tag like `v1.0.0` automatically publishes a GitHub Release.)*

### 🔒 Security Note
Because accounts are injected into the client executable at build time without a private backend server, the build script applies random per-build XOR obfuscation to avoid plaintext storage. **Never** commit raw account files or secrets to the public repository.

---

## 🇮🇷 فارسی

### ✨ ویژگی‌ها
- **رابط کاربری گیمینگ و شیشه‌ای ققنوس آتشین**: پس‌زمینه مشکی عمیق، افکت‌های بلوری و شیشه‌ای (Glassmorphism)، نورپردازی نئونی نارنجی/قرمز/طلایی و انیمیشن‌های روان.
- **اتصال مستقیم بدون نیاز به لاگین کاربر**: تب افزودن اکانت دستی به‌طور کامل حذف شده است و کاربر تنها با یک کلیک متصل می‌شود.
- **انتخاب رندوم اکانت فعال (استخر مخفی)**: اکانت‌های ازپیش‌آماده فایرفاکس در زمان بیلد از طریق **GitHub Secrets** داخل هسته برنامه تزریق و مبهم‌سازی می‌شوند و برنامه هنگام اتصال به‌صورت تصادفی (`crypto/rand`) به یکی از اکانت‌های فعال و دارای حجم باقی‌مانده وصل می‌شود.
- **خروجی همزمان Setup و Portable (ویندوز x64)**: ورک‌فلو گیت‌هاب اکشن هر دو نسخه نصبی و پرتابل را به‌صورت خودکار تولید می‌کند.
- **دوزبانه (فارسی و انگلیسی)**: پشتیبانی کامل از فارسی راست‌به‌چپ (پیش‌فرض) و انگلیسی با دکمه سوییچ سریع.

### 🚀 راهنمای دریافت فایل exe از گیت‌هاب اکشن
1. یک مخزن (Repository) عمومی در گیت‌هاب بسازید و فایل‌های این پروژه را داخل آن آپلود کنید.
2. از برنامه اصلی بکاپ اکانت‌ها را تهیه کنید (`Accounts → Save a backup`).
3. فایل `backup.zip` را در ویندوز با PowerShell به Base64 تبدیل کنید:
   ```powershell
   [Convert]::ToBase64String([IO.File]::ReadAllBytes("backup.zip")) | Set-Clipboard
   ```
4. در گیت‌هاب به مسیر **Settings → Secrets and variables → Actions → New repository secret** بروید و یک Secret جدید با نام `PHOENIX_ACCOUNTS_ZIP_B64` بسازید و متن Base64 را داخل آن پیست کنید.
5. از تب **Actions** ورک‌فلو **Build Phoenix VPN (Windows x64)** را اجرا کنید و پس از اتمام، فایل‌های `Setup-x64.exe` و `Portable-x64.zip` را از بخش **Artifacts** دانلود کنید.

---

## ⚠️ Disclaimer & Credits
Phoenix VPN is an independent, unofficial client based on [`armanlife/arman-vpn-client`](https://github.com/armanlife/arman-vpn-client) under the **GNU GPL-3.0 License**. It is **not** affiliated with, endorsed by, or maintained by Mozilla or Arman VPN. Please review Mozilla's terms of service and keep this repository's `LICENSE` file intact.
