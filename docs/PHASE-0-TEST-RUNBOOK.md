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

## APK fixture اختصاصی پروژه (پس از موفق شدن GitHub Actions)

Workflow: [Build MYD APK Lab fixture](../.github/workflows/build-apk-fixture.yml)

Artifact با نام `myd-apk-lab-fixture` را از تب Actions همان اجرای موفق دریافت کنید. APK مورد انتظار:

`app-debug.apk`

روی Windows، در PowerShell:

```powershell
$APK = 'D:\APK-Lab-Test\app-debug.apk'
Get-FileHash $APK -Algorithm SHA256
jadx-gui $APK
apktool d $APK -o 'D:\APK-Lab-Test\decoded' -f
```

پس از بررسی خروجی decode، ابتدا یک کلید تست محلی بسازید (این فایل را به Git اضافه نکنید):

```powershell
keytool -genkeypair -v -keystore 'D:\APK-Lab-Test\test-only.jks' -alias myd-fixture -keyalg RSA -keysize 2048 -validity 3650
```

سپس rebuild، align، sign و verify را انجام دهید:

```powershell
apktool b 'D:\APK-Lab-Test\decoded' -o 'D:\APK-Lab-Test\rebuilt-unsigned.apk'
zipalign -f -p 4 'D:\APK-Lab-Test\rebuilt-unsigned.apk' 'D:\APK-Lab-Test\rebuilt-aligned.apk'
apksigner sign --ks 'D:\APK-Lab-Test\test-only.jks' --out 'D:\APK-Lab-Test\rebuilt-signed.apk' 'D:\APK-Lab-Test\rebuilt-aligned.apk'
apksigner verify --verbose --print-certs 'D:\APK-Lab-Test\rebuilt-signed.apk'
zipalign -c -v 4 'D:\APK-Lab-Test\rebuilt-signed.apk'
```

کلید `test-only.jks` را فقط محلی بسازید؛ هرگز در Git قرار ندهید. اگر هنوز ابزارهای Windows نصب نشده‌اند، فعلاً فقط Artifact را دریافت و SHA-256 آن را ثبت کنید؛ مراحل CLI بالا پس از نصب ابزارها اجرا شوند. برای تست Termux، به‌علت اینکه Apktool در Android رسماً پشتیبانی نمی‌شود و فضای گوشی محدود است، تست decode/build روی گوشی را اجباری نمی‌کنیم.


### اجرای دستی Workflow

1. مخزن [MYD APK Lab](https://github.com/mydsoftware/myd-apk-lab) را باز کنید.
2. وارد تب **Actions** شوید.
3. Workflow با نام **Build MYD APK Lab fixture** را انتخاب کنید.
4. روی **Run workflow** کلیک کنید و شاخه `main` را انتخاب کنید.
5. پس از پایان اجرا، فقط اگر وضعیت سبز و موفق بود، از بخش Artifacts فایل `myd-apk-lab-fixture` را دریافت کنید.
6. اگر اجرا شکست خورد، لینک اجرای workflow و متن خطای اولین step قرمز را ارسال کنید؛ APK را موفق فرض نکنید.
