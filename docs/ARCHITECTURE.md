# معماری Web-first در MYD APK Lab

## ۱. تصمیم محصول

MYD APK Lab یک **اپلیکیشن وب محلی و واکنش‌گرا** است. تمام کاربران با یک رابط وب مشترک کار می‌کنند؛ رابط Windows و Android جداگانه ساخته نمی‌شود.

- Windows میزبان Backend، فایل‌ها، پایگاه داده و موتورهای سنگین است.
- Android از طریق مرورگر به رابط وب متصل می‌شود و در شبکه محلی می‌تواند از موتور Windows استفاده کند.
- در نسخه اول، Android میزبان مستقل موتور کامل تحلیل و Build نیست؛ این تصمیم با توجه به محدودیت منابع و پیچیدگی ابزارهای APK گرفته شده است.
- هیچ سرویس ابری یا حساب کاربری خارجی برای اجرای پایه لازم نیست.

## ۲. نمای کلان

```text
       Windows Browser                    Android Browser
              |                                  |
              +----------- HTTPS / LAN ----------+
                              |
                       Web Application
                    React + TypeScript + Vite
                              |
                         FastAPI API
                              |
             +----------------+----------------+
             |                |                |
        Project Service   Job Manager      Auth/Pairing
             |                |
          SQLite         Worker Queue
                              |
                       Tool Adapters
                              |
                 JADX / Apktool / ADB /
                  zipalign / apksigner
                              |
                       Local Workspace
             Original / Working / Builds / Logs
```

در حالت استفاده محلی روی Windows، مرورگر و Backend روی همان دستگاه هستند. دسترسی Android فقط پس از فعال‌سازی LAN و Pairing انجام می‌شود.

## ۳. پشته فنی نسخه اول

| بخش | انتخاب مبنا | دلیل |
|---|---|---|
| Frontend | React + TypeScript + Vite | رابط ماژولار، توسعه سریع و پشتیبانی خوب از PWA |
| UI | Responsive web components | یک تجربه واحد برای موبایل و دسکتاپ |
| Backend | Python + FastAPI | اتصال طبیعی به ابزارهای Python و ساخت API تایپ‌شده |
| Database | SQLite | نصب و نگه‌داری ساده برای اپ محلی تک‌کاربره |
| Job manager | صف داخلی SQLite/worker | عدم نیاز به Redis یا سرویس جانبی در نسخه اول |
| Progress | SSE ابتدا؛ WebSocket در صورت نیاز | ارسال وضعیت و لاگ عملیات طولانی |
| File storage | فایل‌سیستم محلی | کنترل کامل مسیرها و حجم artifactها |
| Packaging | اجرای Backend و Frontend محلی؛ بسته‌بندی بعدی | ابتدا توسعه و آزمون، سپس installer |

این انتخاب‌ها baseline هستند؛ در فاز یک با نمونه واقعی اعتبارسنجی می‌شوند. تا قبل از مشاهده محدودیت واقعی، Redis، Docker یا پایگاه داده سروری اضافه نمی‌شود.

## ۴. اجزای Frontend

### صفحات اصلی
- Dashboard: پروژه‌های اخیر، فضای مصرف‌شده و Jobهای در حال اجرا
- Projects: ایجاد، جست‌وجو، فیلتر و آرشیو پروژه
- Import: دریافت APK و اعتبارسنجی اولیه فایل
- APK Overview: package name، version، SDK، ABI، hash و اندازه
- Manifest: اجزای برنامه، permissionها و intent filterها
- Analysis: گزارش‌ها، DEX، کلاس‌ها و منابع
- Workspace: مرور فایل‌های Decode شده و ویرایش کنترل‌شده
- Diff & Patches: مقایسه تغییرات و تأیید Patch
- Builds: خروجی‌ها، zipalign، امضا و Verify
- Jobs & Logs: پیشرفت، خروجی ابزار، خطا و امکان مشاهده جزئیات
- Settings: مسیر workspace، ابزارها، امنیت LAN و تنظیمات

### رفتار Responsive
- Desktop: نوار کناری، پنل چندستونه، جدول‌ها و پنجره جزئیات
- Tablet: نوار کناری جمع‌شونده و پنل‌های تطبیقی
- Mobile: ناوبری فشرده، کارت‌ها، تب‌ها و فرم‌های تک‌ستونه
- عملیات سنگین باید از UI جدا و غیرمسدودکننده باشند؛ کاربر بتواند صفحه را ترک کند و بعداً نتیجه Job را ببیند.

## ۵. Backend و سرویس‌ها

### API
مسیرهای نسخه‌دار با پیشوند `/api/v1`:
- `/health`: سلامت سرویس
- `/projects`: مدیریت پروژه‌ها
- `/artifacts`: دریافت و فهرست فایل‌ها
- `/analysis`: درخواست تحلیل و گزارش
- `/jobs`: ساخت، مشاهده و لغو امن Job
- `/tools`: وضعیت و نسخه ابزارهای نصب‌شده
- `/builds`: خروجی‌های Build و Verify
- `/pairing`: اتصال دستگاه‌های مجاز در LAN

نام و قرارداد نهایی endpointها هنگام پیاده‌سازی OpenAPI تثبیت می‌شود.

### Job Manager
- عملیات طولانی در درخواست HTTP اجرا نمی‌شود.
- هر Job وضعیت، زمان شروع/پایان، درصد تقریبی، ورودی‌ها، خروجی‌ها و لاگ دارد.
- وضعیت‌ها: queued، running، succeeded، failed، cancelled.
- اجرای هم‌زمان ابزارهای سنگین محدود و قابل تنظیم است.
- Worker با آرگومان‌های مجزا subprocess را اجرا می‌کند؛ shell interpolation ممنوع است.
- timeout، لغو فرایند فرزند و پاک‌سازی فایل موقت باید مدیریت شود.

### Tool Adapters
هر Adapter باید قرارداد مشترک داشته باشد:
- detect و version
- capabilities و platform support
- validate inputs
- execute با آرگومان‌های امن
- collect stdout/stderr و exit code
- validate outputs
- report structured result

## ۶. ذخیره‌سازی و مدل داده

SQLite برای metadata و وضعیت گردش‌کار استفاده می‌شود؛ محتوای حجیم فایل‌ها در فایل‌سیستم باقی می‌ماند.

موجودیت‌ها:
- Project
- Artifact
- ToolInstallation
- Job
- JobEvent
- AnalysisReport
- Patch
- Build
- TestRun
- PairedDevice

ساختار workspace:

```text
data/
  app.db
  workspace/
    projects/
      <project-id>/
        original/
        working/
        decoded/
        patches/
        builds/
        reports/
        logs/
        temp/
```

Original immutable است؛ هیچ endpoint یا Worker نباید آن را overwrite کند. نام فایل و مسیر کاربر نباید بدون canonicalization و کنترل containment وارد مسیرهای اجرایی شوند.

## ۷. امنیت و شبکه محلی

### اجرای محلی
- Backend به‌صورت پیش‌فرض فقط روی loopback اجرا می‌شود.
- سرویس نباید بدون اقدام صریح کاربر روی `0.0.0.0` یا اینترنت bind شود.
- هیچ port forwarding یا cloud tunnel به‌صورت پیش‌فرض فعال نمی‌شود.

### Pairing در LAN
- کاربر از Windows گزینه «فعال‌سازی دسترسی LAN» را صریحاً روشن می‌کند.
- Pairing با کد یک‌بارمصرف و تأیید روی میزبان انجام می‌شود.
- هر دستگاه token مستقل و قابل لغو دارد.
- کانال ارتباطی TLS است؛ استفاده از HTTP ساده برای ارسال فایل یا token مجاز نیست.
- دسترسی Android به مسیرهای فایل و عملیات حساس محدود و قابل کنترل است.
- CORS فقط originهای مورد انتظار را می‌پذیرد؛ CORS جایگزین احراز هویت نیست.
- فایل‌های آپلودی از نظر اندازه، پسوند، ساختار و مسیر ذخیره‌سازی اعتبارسنجی می‌شوند.

### اجرای ابزارها
- فقط فایل‌های داخل workspace مجاز به عملیات هستند.
- آرگومان‌ها به‌صورت آرایه به subprocess داده می‌شوند.
- محدودیت اندازه فایل، timeout و تعداد Job هم‌زمان وجود دارد.
- APK اصلی اجرا نمی‌شود؛ تست پویا فقط روی Emulator یا دستگاه تست مجاز انجام می‌شود.
- کلید خصوصی امضا در دیتابیس، گزارش یا Git ذخیره نمی‌شود.

## ۸. Android به‌عنوان Web Client

- رابط وب در مرورگر Android به‌صورت Responsive باز می‌شود.
- نصب PWA اختیاری است و پس از تثبیت HTTPS و manifest/service worker فعال می‌شود.
- در فاز اول، Android از API میزبان Windows برای تحلیل و Build استفاده می‌کند.
- قابلیت‌های مستقل Android به امکانات سبک مرورگر و فایل‌های در دسترس محدود است؛ Decode/Rebuild سنگین محلی جزو تعهد نسخه اول نیست.
- اگر بعداً نیاز به اجرای مستقل روی Android اثبات شد، به‌عنوان Backend/Worker جداگانه و بدون شکستن UI مشترک طراحی می‌شود.

## ۹. فازبندی فنی مرتبط

1. **Phase 0:** ممیزی ابزارها، امنیت، سازگاری و APK fixture.
2. **Phase 1:** اسکلت Web UI، FastAPI، SQLite، workspace، پروژه‌ها و Job Manager.
3. **Phase 2:** Tool Registry و اتصال Windows به JADX و Apktool.
4. **Phase 3:** چرخه Decode/Edit/Rebuild/Align/Sign/Verify در UI.
5. **Phase 4:** Android browser client، PWA و Pairing امن LAN.
6. **Phase 5:** Diff، نسخه‌بندی، گزارش و Rollback.
7. **Phase 6:** تحلیل پیشرفته و فرمت‌های بسته‌بندی دیگر.
8. **Phase 7:** دستیار AI محلی با Patchهای نیازمند تأیید.
9. **Phase 8:** سخت‌سازی، تست سازگاری و انتشار.

## ۱۰. تصمیم‌های تثبیت‌شده و موارد باز

### تثبیت‌شده
- محصول Web-first و رابط واحد Responsive است.
- Windows میزبان اصلی موتور سنگین است.
- Android از مرورگر و LAN امن استفاده می‌کند.
- Backend محلی و Local-first است.
- baseline نسخه اول: React/TypeScript/Vite، FastAPI، SQLite و Worker داخلی.

### باز برای تست فاز یک
- روش نهایی بسته‌بندی Backend و Frontend برای Windows
- راهکار عملی TLS در LAN بدون نیاز به سرویس ابری
- انتخاب SSE یا WebSocket بر اساس نیاز واقعی UI
- سقف اندازه Upload و تعداد Jobهای هم‌زمان
- جزئیات نصب PWA و cache؛ فایل APK و خروجی‌های حساس نباید وارد cache مرورگر شوند.
