# اجرای عملی ممیزی فاز صفر

این مرحله فقط وضعیت ابزارها را جمع‌آوری می‌کند. اسکریپت‌ها read-only هستند و چیزی نصب یا حذف نمی‌کنند.

## Windows

در PowerShell از ریشه مخزن اجرا کنید:

    .\scripts\windows\preflight.ps1

خروجی کامل را ارسال کنید. اسکریپت نسخه Windows، RAM، مسیر ابزارهای Java/JADX/Apktool/ADB/SDK/Docker و دستگاه‌های متصل را گزارش می‌کند.

JADX: نسخه فعلی صفحه رسمی Release برابر 1.5.7 است. برای Windows فایل MSI یا ZIP همراه JRE را از این صفحه بگیرید:
https://github.com/skylot/jadx/releases/latest

Apktool: نسخه ممیزی‌شده 3.0.3 است. نصب را فقط از راهنمای رسمی انجام دهید:
https://apktool.org/docs/install/
https://github.com/iBotPeaches/Apktool/releases

Android SDK Build Tools شامل apksigner و zipalign است. اگر SDK نصب است از همان استفاده کنید:
https://developer.android.com/tools

## Android / Termux

در Termux اجرا کنید:

    bash scripts/android/termux-preflight.sh

خروجی کامل را ارسال کنید. اسکریپت نسخه Android/API، معماری، RAM، فضای ذخیره‌سازی و ابزارهای موجود را ثبت می‌کند.

Decode را از مخزن رسمی دریافت و نصب کنید؛ سپس فقط Open/Analyze را با APK آزمایشی مجاز تست کنید:
https://github.com/Llucs/Decode

Apktool اجرای رسمی و پشتیبانی‌شده روی Android ندارد؛ طبق FAQ رسمی به‌دلیل ناسازگاری AAPT و برخی محیط‌های Android. بنابراین در این فاز Apktool فقط روی Windows ارزیابی می‌شود:
https://apktool.org/docs/faq/

## تست اولیه Windows پس از نصب

با APK متعلق به خودتان یا دارای مجوز تحلیل، مسیر نمونه را جایگزین کنید:

    $APK = 'D:\APK-Lab-Test\sample.apk'
    Get-FileHash $APK -Algorithm SHA256
    apktool d $APK -o 'D:\APK-Lab-Test\decoded' -f
    jadx-gui $APK

فعلاً rebuild، sign یا نصب APK انجام ندهید. معیار اولیه فقط بازشدن APK در JADX، decode موفق Apktool و حفظ فایل اصلی است.

## برای بستن فاز صفر لازم است

- خروجی کامل اسکریپت Windows
- خروجی کامل اسکریپت Termux
- نسخه و نتیجه اجرای JADX و Apktool
- نتیجه نصب و Open/Analyze در Decode روی A54
- نوع و اندازه APK آزمایشی؛ خود فایل را فعلاً لازم نیست ارسال کنید.

## منابع

- https://github.com/skylot/jadx/releases/latest
- https://apktool.org/docs/install/
- https://apktool.org/docs/faq/
- https://developer.android.com/tools
- https://developer.android.com/tools/apksigner
- https://github.com/Llucs/Decode