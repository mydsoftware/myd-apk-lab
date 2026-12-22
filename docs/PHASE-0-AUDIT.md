# فاز صفر — ممیزی ابزارها و وابستگی‌ها

## هدف
انتخاب ابزارهای قابل اتکا برای تحلیل، ویرایش، بازسازی و آزمون APK در Windows و Android. هیچ ابزار صرفاً به دلیل محبوبیت یا وجود در GitHub تأیید نهایی نمی‌شود.

## مخازن نامزد اولیه

| ابزار/پروژه | کاربرد مورد بررسی | نکته ممیزی |
|---|---|---|
| MobSF | تحلیل ایستا/پویا و گزارش امنیتی | ابزار مکمل تحلیل؛ موتور اصلی rebuild نیست |
| JADX | تبدیل DEX به نمایش Java و منابع | خروجی decompile عموماً سورس اصلی قابل کامپایل نیست |
| Apktool | Decode/Rebuild منابع و Smali | ابزار محوری چرخه منابع و Smali |
| Androguard | تحلیل ساختاری APK/DEX و اسکریپت‌پذیری | مناسب تحلیل برنامه‌پذیر |
| Mythosaur RE | گردش‌کار مهندسی معکوس | نسخه Java و سازگاری باید بررسی شود |
| Decode | ابزار/رابط تحلیل و ویرایش APK | پشتیبانی واقعی Android و نگه‌داری بررسی شود |
| ApkForge | گردش‌کار APK | دامنه و کیفیت پیاده‌سازی باید اعتبارسنجی شود |
| APKScope | بررسی و تحلیل APK | وضعیت انتشار و قابلیت‌های واقعی بررسی شود |
| apk-utilities | ابزارهای کمکی APK | نقش مکمل و مجوز بررسی شود |
| ReAPK | گردش‌کار decode/rebuild | فعالیت و امنیت وابستگی‌ها بررسی شود |

## پیوندهای مرجع

- https://github.com/MobSF/Mobile-Security-Framework-MobSF
- https://github.com/skylot/jadx
- https://github.com/iBotPeaches/Apktool
- https://github.com/androguard/androguard
- https://github.com/Durgeshkt/mythosaur-re
- https://github.com/Llucs/Decode
- https://github.com/K1LLLAGT/apkforge
- https://github.com/suffixing/apkscope
- https://github.com/ViRb3/apk-utilities
- https://github.com/xzyyysh/ReAPK

## چک‌لیست ممیزی برای هر ابزار

- [ ] مخزن رسمی و مالکیت آن تأیید شود.
- [ ] آخرین Release و تاریخ انتشار بررسی شود.
- [ ] وضعیت فعالیت و پاسخ‌گویی به issueها بررسی شود.
- [ ] License و محدودیت استفاده مشخص شود.
- [ ] وابستگی‌ها و ریسک زنجیره تأمین بررسی شود.
- [ ] نصب و اجرا در محیط ایزوله آزمایش شود.
- [ ] نسخه‌های Windows و Android جداگانه ارزیابی شوند.
- [ ] ورودی/خروجی و محدودیت‌های ابزار ثبت شود.
- [ ] تست با APK آزمایشی مجاز انجام شود.
- [ ] جایگزین و تصمیم نهایی ثبت شود.

## ماتریس پلتفرم

| ابزار | Windows | Android | نقش اولیه |
|---|---|---|---|
| JADX | نامزد اصلی | نیازمند ارزیابی | تحلیل DEX |
| Apktool | نامزد اصلی | نیازمند ارزیابی | Decode/Rebuild |
| Androguard | نامزد اصلی | نیازمند ارزیابی | تحلیل ساختاری |
| MobSF | Docker/محیط ایزوله | از طریق مرورگر LAN | تحلیل امنیتی |
| ADB | بله | ابزار سمت میزبان | نصب و آزمون |
| Ghidra | در صورت نیاز | خیر، در معماری پایه | تحلیل Native |

این جدول وضعیت تأیید نهایی نیست؛ صرفاً ماتریس اولیه بررسی است.

## خروجی‌های الزامی فاز صفر

1. جدول نسخه پایدار و حداقل پیش‌نیاز هر ابزار
2. جدول مجوزها و سازگاری استفاده در پروژه
3. ارزیابی سلامت مخزن و ریسک وابستگی‌ها
4. نتایج نصب و اجرای آزمایشی در Windows
5. ارزیابی عملی گزینه‌های Android
6. تصمیم نهایی: Adopt / Trial / Reject برای هر ابزار
7. فهرست موارد خارج از دامنه نسخه اول

## خط قرمزهای امنیتی

- APK اصلی هرگز overwrite نشود.
- فایل ناشناس بدون محیط ایزوله اجرا نشود.
- کلید امضا و رمز آن وارد Git نشود.
- ابزارهای خارجی با آرگومان‌های کنترل‌شده و بدون shell interpolation اجرا شوند.
- نصب و آزمون پویا فقط روی Emulator یا دستگاه تست مجزا انجام شود.
- هدف پروژه تحلیل و تغییر مجاز نرم‌افزار است.


## نتایج بررسی مستندات و مخازن — 2026-12-22

> این بخش ممیزی آنلاین مخازن و مستندات رسمی است؛ به معنی نصب و آزمون عملی ابزارها روی دستگاه نیست.

| ابزار | شواهد فعلی | مجوز مشاهده‌شده | تصمیم موقت | توضیح |
|---|---|---|---|---|
| JADX | نسخه 1.5.7؛ Java runtime 11+؛ ساخت از سورس JDK 17+ | Apache-2.0 | Adopt برای تحلیل Windows | نمایش Java کامل تضمین نمی‌شود؛ خروجی برای فهم کد است نه سورس قابل build مجدد |
| Apktool | نسخه 3.0.3؛ Java حداقل 8؛ شاخه main برای 3.x و شاخه 2.x نگه‌داری | Apache-2.0 | Adopt برای Decode/Rebuild | قبل از تثبیت باید با APKهای نمونه و سازگاری aapt تست شود |
| Android SDK Build Tools | apksigner و zipalign رسمی؛ verify پشتیبانی می‌شود | مجوز ابزارهای Android SDK | Adopt برای Sign/Verify | ترتیب صحیح: zipalign سپس sign؛ پس از امضا هیچ تغییری در APK انجام نشود |
| MobSF | نسخه 4.7.1؛ Docker توصیه/پشتیبانی می‌شود؛ تحلیل ایستا و پویا | GPL-3.0 | Trial به‌صورت سرویس جدا | از کد MobSF در هسته کپی نشود؛ بررسی تعهدات GPL پیش از توزیع bundle الزامی است |
| Androguard | شاخه 5.0.0 توسعه‌یافته؛ Python >=3.10؛ وابستگی‌های Rust برای extras | Apache-2.0 | Trial، نه وابستگی پایه | PyPI در زمان بررسی هنوز 4.1.4 را ارائه می‌کند؛ نصب ساده pip نسخه 5 را نصب نمی‌کند |
| Decode (Llucs) | اپ Android با تحلیل، JADX، Smali، ویرایش منابع، rebuild و signing؛ Android 8/API 26+ و RAM پیشنهادی 4GB+ | Apache-2.0؛ وابستگی‌های اعلام‌شده Apache/BSD | Trial برای Android | نامزد مناسب برای آزمون روی گوشی واقعی؛ بررسی عملی امنیت فایل، crash و پایداری لازم است |
| Mythosaur RE | برنامه Java/Swing؛ installer با JRE همراه؛ build از سورس JDK 21+؛ تحلیل ایستا و patch | MIT | Trial برای مقایسه Windows | قابلیت‌های CFG، cross-reference و چند decompiler جذاب‌اند؛ dynamic/network suite نیست و جامعه/تعداد commit محدود است |
| ApkForge | اپ Android minSdk 26؛ engine مبتنی بر JVM و CLI مبتنی بر Bash/Termux | مجوز قابل تأیید در بررسی فعلی پیدا نشد | Hold | تا تعیین مجوز صریح و بررسی release/تاریخچه، کد یا binary آن وارد محصول نمی‌شود |
| ReAPK | افزونه VS Code؛ MIT؛ از Apktool 2.9.3 pin شده و ابزارها را دانلود می‌کند | MIT | Reference only | برای ایده‌گیری از workflow مناسب؛ وابستگی به VS Code و دانلود ابزارهای بیرونی با معماری مستقل MYD منطبق نیست |
| apk-utilities | اسکریپت‌های Bash برای pull/decode/build/sign/install؛ در Windows با WSL | مجوز/انتشار رسمی در این بررسی قطعی نشد؛ release ندارد | Helper reference | برای طراحی command recipes مفید؛ به‌عنوان dependency یا کد قابل توزیع پذیرفته نشود |
| APKScope | صفحه مخزن در بررسی فعلی قابل دریافت و اعتبارسنجی نبود | نامشخص | Reject pending verification | تا احراز مخزن رسمی، مجوز و فعالیت، از shortlist اجرایی خارج است |

### پیوندهای مرجع بررسی‌شده

- JADX: https://github.com/skylot/jadx و https://github.com/skylot/jadx/releases
- Apktool: https://github.com/iBotPeaches/Apktool و https://github.com/iBotPeaches/Apktool/releases
- Apktool install: https://apktool.org/docs/install/
- MobSF: https://github.com/MobSF/Mobile-Security-Framework-MobSF و https://github.com/MobSF/Mobile-Security-Framework-MobSF/releases
- MobSF Docker: https://github.com/MobSF/docs/blob/master/running_mobsf_docker.md
- Androguard: https://github.com/androguard/androguard و https://github.com/androguard/androguard/releases
- Decode: https://github.com/Llucs/Decode
- Mythosaur RE: https://github.com/Durgeshkt/mythosaur-re
- ApkForge: https://github.com/K1LLLAGT/apkforge
- ReAPK: https://github.com/xzyyysh/ReAPK
- apk-utilities: https://github.com/ViRb3/apk-utilities
- Android signing: https://developer.android.com/tools/apksigner و https://developer.android.com/build/building-cmdline

## معماری ابزار پیشنهادی پس از بررسی آنلاین

1. هسته Windows در نسخه اول: JADX + Apktool + Android SDK Build Tools.
2. تحلیل امنیتی: MobSF به‌صورت سرویس مستقل و اختیاری؛ نه کتابخانه درون‌هسته‌ای.
3. تحلیل برنامه‌پذیر: ابتدا Adapter ساده برای ابزارهای پایه؛ Androguard پس از تعیین نسخه قابل نصب و تست.
4. Android: Decode به‌عنوان نامزد اول آزمون عملی؛ ApkForge تا روشن‌شدن مجوز متوقف بماند.
5. Mythosaur RE در آزمون مقایسه‌ای قرار گیرد تا مشخص شود کدام قابلیت‌های آن ارزش پیاده‌سازی مستقل دارند.
6. هیچ فایل اجرایی، کد یا کلید امضا از مخازن نامزد بدون بررسی hash، مجوز و منشأ وارد مخزن MYD نشود.

## راهنمای اجرای تست عملی

دستورهای گام‌به‌گام و اسکریپت‌های فقط‌خواندنی برای Windows و Android در [PHASE-0-TEST-RUNBOOK.md](PHASE-0-TEST-RUNBOOK.md) قرار دارند.

## کارهای باز برای بستن فاز صفر

- [ ] دانلود و بررسی Releaseهای انتخابی و checksum/signature در صورت ارائه
- [ ] نصب و اجرای JADX و Apktool روی Windows هدف
- [ ] اجرای یک سناریوی decode/rebuild/sign/verify با APK آزمایشی مجاز
- [ ] نصب و تست Decode روی Android هدف؛ آزمون فایل بزرگ و مدیریت حافظه
- [ ] اجرای MobSF در Docker و بررسی دسترسی محلی و محدودیت‌های امنیتی
- [ ] تست Androguard 4.1.4 در برابر شاخه 5 از سورس و ثبت مشکلات نصب
- [ ] بررسی دقیق LICENSE و dependency notices برای ابزارهای کمکی منتخب
- [ ] ثبت خروجی واقعی، نسخه‌ها، hashها و لاگ‌ها در گزارش فاز صفر

**وضعیت فاز صفر:** بررسی آنلاین و انتخاب موقت ابزارها انجام شد؛ ممیزی نصب و آزمون عملی هنوز باز است.


## نتایج Preflight واقعی دستگاه‌ها — 2026-12-22

### Windows
- Windows 10 Enterprise، نسخه 10.0.19045، معماری 64-bit
- RAM گزارش‌شده: 11.91 GB
- Java: Eclipse Temurin OpenJDK 17.0.21؛ خروجی نسخه بدون خطا در اجرای دوم ثبت شد.
- Git موجود است.
- JADX، Apktool، ADB، SDK Manager، apksigner، zipalign و Docker در PATH شناسایی نشدند.
- ANDROID_HOME و ANDROID_SDK_ROOT تنظیم نشده‌اند.
- اسکریپت preflight پس از اصلاح capture خروجی stderr در PowerShell 5.1 بدون خطای کاذب اجرا شد.

### Android / Termux
- دستگاه: Samsung SM-A546E؛ Android 16 / API 36؛ معماری aarch64
- RAM کل: 7,614,472 kB؛ RAM در دسترس هنگام آزمون: 1,846,928 kB
- فضای داده: 225 GB کل، 216 GB مصرف‌شده، حدود 9.2 GB آزاد؛ مصرف 96 درصد.
- Java: OpenJDK 21.0.13
- Git، Python 3.14.11، Clang 21.1.8 و CMake 4.5.2 موجودند.
- aapt و apktool در PATH شناسایی شدند؛ نسخه و عملکرد واقعی آن‌ها هنوز تست نشده است.
- ADB و JADX شناسایی نشدند.
- Termux:API نصب است.

### تصمیم عملیاتی مبتنی بر نتایج دستگاه
1. Windows میزبان اصلی تحلیل و rebuild خواهد بود؛ نصب ابزارهای JADX و Android SDK Command-line/Build Tools در اولویت است.
2. در Android فعلاً ابزار جدید یا بسته حجیم نصب نشود؛ ابتدا فضای آزاد افزایش یابد و نسخه/عملکرد apktool و aapt موجود بررسی شود.
3. به‌علت محدودیت فضای آزاد و RAM در دسترس لحظه آزمون، اجرای MobSF/Docker روی گوشی خارج از برنامه است.
4. JADX روی Android در این مرحله ضروری نیست؛ تحلیل سنگین به Windows واگذار می‌شود.
5. نصب Decode روی A54 تا آزادسازی فضای ذخیره‌سازی و بررسی حجم APK آزمایشی به تعویق می‌افتد.
6. وجود apktool در Termux به‌تنهایی به معنی پشتیبانی رسمی Apktool از Android نیست؛ فقط یک نصب محلی/آزمایشی است و باید با احتیاط و APK مجاز ارزیابی شود.

**وضعیت:** پیش‌بررسی سخت‌افزار و ابزارهای موجود هر دو دستگاه انجام شد؛ آزمون عملکرد واقعی ابزارها و نصب هسته Windows باقی است.


### آزمون CLI ابزارهای موجود در Termux — 2026-12-22

خروجی کاربر نشان می‌دهد:
- `apktool --version`: مقدار `3.0.3-dirty`
- `apktool --help`: بدون خطا اجرا شده و دستورات decode/build و گزینه‌های مرتبط را نمایش داده است.
- نسخه Smali/Baksmali همراه: `3.0.9-dev`
- `aapt version`: مقدار `Android Asset Packaging Tool, v0.2-android-16.0.0_r4`
- Python: `3.14.11`

**تفسیر:** اجرای CLI و نمایش راهنما تأیید شد؛ اما هنوز decode یا build واقعی APK آزمایش نشده است. پس Apktool در Termux فقط در وضعیت **Trial / CLI verified** قرار دارد، نه Adopt. پسوند `dirty` و وابستگی‌های dev نشان می‌دهد این build را نباید بدون بررسی منشأ/بسته و تست خروجی، معادل release رسمی و تمیز 3.0.3 دانست. نسخه aapt نیز باید در تست واقعی با APK fixture بررسی شود.

**تست‌های باز Termux:**
- [x] تعیین مسیر و منبع نصب apktool و مالکیت فایل توسط بسته Termux (مالک بسته `apktool` تأیید شد)
- [x] ثبت SHA-256 فایل اجرایی/اسکریپت apktool و binary مربوط به aapt
- [ ] اجرای decode و build روی APK آزمایشی ساخته‌شده توسط خود پروژه
- [ ] مقایسه Manifest و منابع ورودی/خروجی و نصب‌پذیری خروجی امضاشده در محیط تست


### تکمیل بررسی منشأ بسته‌ها در Termux — 2026-12-22

خروجی کاربر از دستورهای `command -v`، `readlink -f` و `dpkg -S`:

| ابزار | مسیر واقعی | مالک ثبت‌شده در dpkg | نتیجه |
|---|---|---|---|
| Apktool | `/data/data/com.termux/files/usr/bin/apktool` | `apktool` | فایل تحت مدیریت بسته Termux است؛ فایل unmanaged یا نصب دستی تشخیص داده نشد. |
| AAPT | `/data/data/com.termux/files/usr/bin/aapt` | `aapt` | فایل تحت مدیریت بسته Termux است؛ فایل unmanaged یا نصب دستی تشخیص داده نشد. |

**تفسیر:** منشأ نصب از نظر مدیریت بسته روشن شد، اما این بررسی به‌تنهایی ناشر/امضای بسته، hash باینری یا تمیزی build را اثبات نمی‌کند. مقدار `3.0.3-dirty` همچنان فقط به‌عنوان نسخه گزارش‌شده ثبت می‌شود و نباید معادل Release رسمی فرض شود.

**گام ممیزی بعدی:** دریافت metadata بسته‌ها با `apt show apktool` و `apt show aapt` و ثبت hash فایل‌ها با `sha256sum`. سپس ساخت APK fixture اختصاصی و اجرای decode/build واقعی.


### تکمیل metadata و SHA-256 بسته‌های Termux — 2026-12-22

خروجی `apt show` و `sha256sum` که کاربر اجرا کرده است:

| مشخصه | Apktool | AAPT |
|---|---|---|
| نسخه بسته APT | `3.0.3-1` | `16.0.0.4-4` |
| Maintainer اعلام‌شده | `xingguangcuican6666` | `@termux` |
| وابستگی‌ها | `openjdk-21, aapt2` | `fmt, libc++, libexpat, libpng, libzopfli, zlib` |
| Homepage | `https://apktool.org/` | `https://github.com/termux/android-build-tools` |
| APT source | `https://mirror.bouwhuis.network/termux/termux-main stable/main aarch64` | همان |
| SHA-256 فایل | `b55b22ec428830febc2dc0ebc521dc3a1266b60f97e4fd3bf834c8964c3b4fed` | `57f1f313a16ffa9c76de4d9eb6341dc485a53fcec629149cc87dcc44c57ab6e9` |

هر دو بسته در خروجی APT به‌عنوان `APT-Manual-Installed: yes` گزارش شده‌اند؛ این فیلد به معنی نصب دستی فایل اجرایی نیست، بلکه وضعیت انتخاب بسته در APT را نشان می‌دهد. مالکیت فایل‌ها پیش‌تر با `dpkg -S` تأیید شده است.

**نکته ممیزی Apktool:** نسخه بسته `3.0.3-1` است، اما Maintainer آن با Maintainer بسته AAPT (`@termux`) متفاوت است و مقدار CLI نیز `3.0.3-dirty` گزارش شده. این تفاوت‌ها به‌تنهایی اثبات‌کننده مشکل یا دست‌کاری نیستند، اما برای تأیید منشأ و زنجیره تأمین کافی هم نیستند. بنابراین Apktool در Termux در وضعیت **Trial** باقی می‌ماند؛ برای پذیرش نهایی باید metadata مخزن/امضای بسته و تست decode/build بررسی شود.

**نتیجه AAPT:** بسته از مسیر `termux-main stable/main aarch64` و با Maintainer برابر `@termux` گزارش شده است. SHA-256 برای شناسایی دقیق فایل ثبت شد؛ hash به‌تنهایی اصالت فایل را اثبات نمی‌کند.

**گام‌های باز:**
- [x] ثبت SHA-256 فایل apktool و aapt
- [ ] بررسی policy و جزئیات امضای repository/package با ابزارهای APT
- [ ] اجرای decode و build روی APK آزمایشی ساخته‌شده توسط خود پروژه
- [ ] مقایسه Manifest و منابع ورودی/خروجی و نصب‌پذیری خروجی امضاشده در محیط تست



### بررسی APT policy، mirror، metadata بسته و کلیدهای Termux — 2026-12-22

خروجی کاربر از `apt-cache policy apktool aapt`:
- هر دو بسته Installed و Candidate یکسان دارند: Apktool `3.0.3-1` و AAPT `16.0.0.4-4`.
- هر دو از index با آدرس `https://mirror.bouwhuis.network/termux/termux-main stable/main aarch64` ارائه شده‌اند.
- mirror مذکور در فهرست رسمی mirrorهای Termux ثبت شده و در آمستردام میزبانی می‌شود؛ mirror یک سرور آینه است و خودِ آدرس mirror، ناشر بسته محسوب نمی‌شود.
- SHA-256 بسته‌های DEB طبق `apt-cache show`:
  - Apktool: `01cd91938b5ff5d2f0370df61cb4a866b61d0a053f81191a9b8450e754fc6a7c`
  - AAPT: `4933bbe27e9aa6c566f317015f42776890b2b90fbc2a0503db6be59a7d37a889`
- این hashها متعلق به archiveهای DEB هستند و با hash فایل اجرایی/اسکریپت نصب‌شده که در بخش قبلی ثبت شده، متفاوت‌اند.

#### تطبیق منشأ Apktool با سورس رسمی Termux

بررسی مستقیم `termux/termux-packages/packages/apktool/build.sh` نشان داد:
- بسته Apktool واقعاً در شاخه رسمی `packages/apktool` مخزن `termux/termux-packages` تعریف شده است.
- نسخه upstream از tag رسمی `iBotPeaches/Apktool v3.0.3` دریافت می‌شود.
- مقدار Maintainer در build recipe دقیقاً `xingguangcuican6666` است؛ بنابراین نام Maintainer متفاوت از `@termux` به‌خودی‌خود نشانه مخزن غیررسمی یا دست‌کاری نیست.
- recipe رسمی Termux عمداً فایل JAR دارای الگوی `*dirty*.jar` را نصب می‌کند؛ بنابراین گزارش CLI با پسوند `3.0.3-dirty` با شیوه build همین recipe سازگار است و به‌تنهایی نشانه آلودگی نیست.
- recipe به `openjdk-21` و `aapt2` وابسته است و دو patch اختصاصی Termux دارد؛ در نتیجه این بسته یک build سازگارشده برای Termux است، نه الزاماً binary یکسان با release عمومی Apktool.
- SHA-256 منبع upstream که در recipe ثبت شده: `22b577d080ca53381c61cbeade7d80ff7a5f365faeb469ec80b2bce6bdd1f763`.

#### بررسی keyring

- `apt-key list` هشدار deprecated داده و مسیر keyringهای موجود در `$PREFIX/etc/apt/trusted.gpg.d` را نمایش داده است؛ این هشدار به معنی شکست امضای بسته نیست.
- سورس رسمی بسته `termux-keyring` نسخه 3.15 در مخزن Termux نشان می‌دهد کلیدهای نگه‌دارندگان و کلید autobuildهای Termux در keyring توزیع می‌شوند. فهرست کاربر نیز چندین کلید متعلق به همین مجموعه را نشان می‌دهد.
- فهرست کلیدها به‌تنهایی مشخص نمی‌کند کدام کلید برای امضای فایل metadata همین index استفاده شده است. خروجی حاضر همچنین شامل نتیجه اجرای تازه `apt update` یا گزارش صریح اعتبارسنجی امضا نیست؛ بنابراین این بخش به‌عنوان مشاهده keyring ثبت می‌شود، نه اثبات مستقل امضای همین index.

#### تصمیم به‌روزشده
- **Apktool Termux:** منشأ بسته از نظر recipe رسمی Termux تأیید شد؛ Maintainer شخصی و پسوند dirty هر دو در recipe upstream قابل توضیح‌اند. وضعیت عملی همچنان **Trial / CLI verified** است، چون decode و rebuild واقعی هنوز انجام نشده است.
- **AAPT Termux:** بسته رسمی Termux با Maintainer برابر `@termux` و نسخه Candidate برابر Installed؛ برای تست fixture مناسب است.
- **Mirror:** `mirror.bouwhuis.network` در فهرست رسمی mirrorهای Termux وجود دارد؛ استفاده از mirror به‌خودی‌خود نشانه استفاده از repository شخص ثالث نامعتبر نیست.
- **زنجیره امضا:** برای بستن این زیرمرحله، نتیجه یک `apt update` تازه بدون GPG/signature warning و در صورت امکان بررسی fingerprint کلید امضاکننده InRelease لازم است. کلیدهای اضافی موجود در keyring را بدون بررسی منبع و وابستگی حذف نکنید.

#### مراجع
- Termux Apktool build recipe: https://github.com/termux/termux-packages/blob/master/packages/apktool/build.sh
- Termux keyring build recipe: https://github.com/termux/termux-packages/blob/master/packages/termux-keyring/build.sh
- Termux official mirror list: https://github.com/termux/termux-packages/wiki/Mirrors
- Apktool upstream: https://github.com/iBotPeaches/Apktool

**گام بعدی:** اجرای تست decode/build واقعی روی APK fixture اختصاصی و کوچک پروژه؛ هم‌زمان در Android فعلاً ابزار جدیدی نصب نشود.


### نتیجه apt update و وضعیت امضای مخازن — 2026-12-22

خروجی اجرای واقعی کاربر:
- `termux-main` از mirror فعلی فایل InRelease و index بسته‌های aarch64 را دریافت کرد؛ خطای امضا یا hash برای این مخزن در خروجی گزارش نشد.
- `termux-x11` نیز InRelease و index خود را دریافت کرد؛ خطای امضا یا hash برای این مخزن در خروجی گزارش نشد.
- مخزن TUR از `tur.kcubeterm.com` فایل InRelease را دریافت کرد، اما فایل `Packages.gz` با metadata مورد انتظار تطابق نداشت: اندازه دریافتی 112698 بایت در برابر 112852 بایت و SHA-256 متفاوت. خود APT پیام `Mirror sync in progress?` را نشان داد.
- در پایان APT اعلام کرد برخی indexها دریافت نشده‌اند و از نسخه‌های قبلی استفاده شده است؛ بنابراین اجرای کلی `apt update` موفق کامل محسوب نمی‌شود.

**تفسیر و اقدام امن:**
1. این خطا مشخصاً mismatch در index مخزن TUR است و به‌تنهایی نشانه حمله یا خرابی کلیدهای Termux نیست؛ محتمل‌ترین توضیح، همگام‌سازی ناتمام mirror یا انتشار هم‌زمان metadata و فایل index است.
2. دریافت موفق indexهای `termux-main` و `termux-x11` بدون خطای اعتبارسنجی در خروجی، نشانه خوبی است؛ با این حال این لاگ به‌تنهایی ممیزی رمزنگاری مستقل همه کلیدها نیست.
3. چون Apktool و AAPT از `termux-main` نصب شده‌اند، خطای TUR به‌تنهایی منشأ همین دو بسته را زیر سؤال نمی‌برد.
4. هیچ hash check یا signature verification را دور نزنید؛ از `--allow-unauthenticated`، غیرفعال‌کردن اعتبارسنجی و حذف کورکورانه keyring استفاده نشود.
5. بعداً `apt update` را دوباره اجرا کنید. اگر فقط TUR همچنان mismatch داشت، فهرست sourceهای فعال را بررسی می‌کنیم و در صورت عدم نیاز به TUR، آن را به‌صورت کنترل‌شده غیرفعال می‌کنیم؛ نه اینکه امنیت APT را خاموش کنیم.

**وضعیت زیرمرحله زنجیره مخازن:** `termux-main` و `termux-x11` بدون خطای قابل مشاهده در این اجرا؛ TUR ناموفق به‌علت mismatch فایل index. بررسی کلیدهای اضافی keyring همچنان لازم نیست و هیچ کلیدی حذف نشود.


### ایجاد APK fixture اختصاصی و خط ساخت تکرارپذیر — 2026-12-22

برای حذف وابستگی تست‌ها به APK شخص ثالث، یک برنامه Android حداقلی و متعلق به MYD APK Lab اضافه شد:

- سورس: `fixtures/android-app/`
- شناسه برنامه: `dev.myd.apklab.fixture`
- نسخه: `1.0.0` (versionCode=1)
- حداقل Android: API 23؛ target API 28
- دارای Activity ساده، Manifest و یک string resource برای بررسی decode منابع.
- وابستگی runtime خارجی ندارد؛ فقط Android framework.
- نسخه ابزار build: Android Gradle Plugin 8.7.3، Gradle 8.9، JDK 17، compile SDK 35.

Workflow مستقل `.github/workflows/build-apk-fixture.yml` با push به مسیرهای fixture و نیز workflow_dispatch اجرا می‌شود. خروجی مورد انتظار APK debug، checksum SHA-256، گزارش AAPT badging و نتیجه apksigner verify است. Artifact با نام `myd-apk-lab-fixture` برای 14 روز نگه‌داری می‌شود.

**مرز شواهد:** اضافه شدن سورس و Workflow تأیید شده است؛ تا زمانی که GitHub Actions با وضعیت موفق اجرا نشود، وجود APK نهایی و صحت build را تأییدشده تلقی نمی‌کنیم. این Workflow فقط fixture را build و امضای debug را verify می‌کند؛ جایگزین تست Apktool decode/rebuild و zipalign مستقل نیست.

#### تست محلی پس از دریافت Artifact

1. APK را در پوشه‌ای مستقل مثل `D:\\APK-Lab-Test\\` قرار دهید و SHA-256 را ثبت کنید.
2. با JADX باز کنید و وجود کلاس `dev.myd.apklab.fixture.MainActivity` را بررسی کنید.
3. با Apktool decode کنید؛ وجود `AndroidManifest.xml`، `res/values/strings.xml` و Smali کلاس Activity را بررسی کنید.
4. از پوشه decode شده rebuild بگیرید؛ فایل ورودی اصلی را دست‌نخورده نگه دارید.
5. خروجی rebuild را با zipalign هم‌تراز، سپس با کلید تست موقت امضا و با apksigner verify بررسی کنید.
6. hash، نسخه ابزارها، لاگ‌ها و مقایسه Manifest/resources را در همین گزارش ثبت کنید. نصب روی گوشی اصلی برای این مرحله لازم نیست.

**وضعیت جدید:** fixture source و CI workflow ایجاد شده‌اند؛ آزمون CI و آزمون محلی ابزارها همچنان باز هستند.


### ممیزی نخستین اجراهای GitHub Actions — 2026-12-22

پس از افزودن workflow، سه اجرای خودکار در GitHub ثبت شدند؛ هر سه با `conclusion=failure` پایان یافتند. بررسی API اجرای workflow نشان داد فهرست jobها خالی است؛ بنابراین در این مرحله هیچ مدرکی از شروع Gradle یا تولید APK وجود ندارد و Artifact ساخته‌شده‌ای در دسترس نیست.

در بازبینی فایل workflow مشخص شد مسیر Android SDK با context مربوط به runner در سطح سراسری workflow تعریف شده بود. این تعریف به سطح job منتقل شد تا context در محدوده مجاز مصرف شود. اصلاح در commit زیر ثبت شد:

- `0ade684c2fa97c2a8063985456d5b8161be2a075`

**محدودیت راستی‌آزمایی:** پس از این اصلاح، اجرای جدیدی در فهرست runها ظاهر نشد؛ بنابراین رفع قطعی مشکل CI هنوز تأیید نشده است. اجرای دستی workflow از تب Actions با گزینه Run workflow لازم است. پس از آن باید وجود job، موفقیت build، Artifact و SHA-256 کنترل شود. تا آن زمان fixture در وضعیت **Source committed / APK not built** باقی می‌ماند.


### بررسی اجرای دستی ناموفق توسط کاربر — 2026-12-22

اجرای دستی شماره 7 با شناسه `51138075892` بررسی شد:

- Event: `workflow_dispatch`
- Commit: `178cd1e765831c46f2e77d706a734cebf0d76f19`
- Conclusion: `startup_failure`
- Jobs API: `total_count=0`
- Artifacts: خالی

این نتیجه با شکست یک دستور Gradle یا خطای نصب Android SDK تفاوت دارد: هیچ Jobای در GitHub ثبت نشده، پس اجرای Stepها آغاز نشده است. در نتیجه از داده‌های در دسترس نمی‌توان علت دقیق startup failure را تعیین کرد و نسبت دادن آن به کد Gradle، SDK یا سورس APK مستند نیست. باید جزئیات خود run در UI GitHub (بخش summary/annotations) یا وضعیت سرویس Actions بررسی شود. تا رفع مشکل راه‌اندازی runner، تغییر تصادفی در سورس fixture یا downgrade کردن ابزارها توجیه ندارد.

لینک اجرای بررسی‌شده: https://github.com/mydsoftware/myd-apk-lab/actions/runs/51138075892

**وضعیت:** CI runner startup blocked؛ APK ساخته نشده و Artifact وجود ندارد. فاز صفر باز می‌ماند.
