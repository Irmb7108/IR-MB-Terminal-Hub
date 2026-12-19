<div align="center">

<img src="package/contents/images/terminal-hub.svg" width="110" alt="IR-MB Terminal Hub">

# IR-MB // TERMINAL HUB

### شش ترمینال، یک ویجت

ویجت اختصاصی اجرای سریع ترمینال‌ها برای KDE Plasma 6

![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-6-1D99F3?style=for-the-badge&logo=kde&logoColor=white)
![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![QML](https://img.shields.io/badge/QML-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![Version](https://img.shields.io/badge/Version-1.1.0-FF3344?style=for-the-badge)

[English](README.md) | **فارسی**

[دانلود آخرین نسخه](https://github.com/Irmb7108/IR-MB-Terminal-Hub/releases/latest) •
[گزارش مشکل](https://github.com/Irmb7108/IR-MB-Terminal-Hub/issues)

</div>

---

## معرفی

ویجت IR-MB Terminal Hub برای دسترسی سریع به ترمینال‌های مختلف
در محیط دسکتاپ KDE Plasma 6 طراحی شده است.

به‌جای قرار دادن چندین آیکون ترمینال روی پنل دسکتاپ،
می‌توانید همه آن‌ها را از طریق یک منوی اختصاصی اجرا کنید.

این ویجت با زبان QML توسعه داده شده و بخشی از مجموعه
IR-MB RED PROTOCOL است.

## پیش‌نمایش

<div align="center">

<img src="screenshots/preview.png" width="400" alt="پیش نمایش ویجت">

</div>

### نمای کامل دسکتاپ

![Desktop](screenshots/desktop.png)

## امکانات

- دسترسی سریع به شش ترمینال
- طراحی اختصاصی تیره
- آیکون SVG اختصاصی
- انیمیشن‌های ملایم
- نمایش آیکون ترمینال‌ها
- اجرای مستقیم Alacritty با کلیک وسط ماوس
- بسته شدن منو پس از انتخاب ترمینال
- بدون نیاز به سرویس پس‌زمینه اختصاصی
- قابلیت نصب بدون دسترسی Root

## ترمینال‌های پشتیبانی‌شده

| ترمینال | وضعیت |
|---------|-------|
| Alacritty | پشتیبانی می‌شود |
| Ghostty | پشتیبانی می‌شود |
| Kitty | پشتیبانی می‌شود |
| WezTerm | پشتیبانی می‌شود |
| Konsole | پشتیبانی می‌شود |
| Foot | پشتیبانی می‌شود |

برنامه‌های ترمینال همراه ویجت نصب نمی‌شوند و باید جداگانه
روی سیستم نصب شده باشند.

## پیش‌نیازها

- KDE Plasma 6
- Qt 6
- Kirigami
- Plasma5Support و موتور اجرایی آن
- نشست کاربری فعال systemd
- ابزار systemd-run
- ابزار kpackagetool6 برای نصب از ترمینال

محیط توسعه و آزمایش اولیه:

- Arch Linux
- KDE Plasma 6.8.4
- Wayland

## نصب

### روش اول: دانلود فایل آماده

از بخش [Releases](https://github.com/Irmb7108/IR-MB-Terminal-Hub/releases)
فایل plasmoid را دانلود کنید.

سپس در مسیر فایل دانلودشده دستور زیر را اجرا کنید:

```bash
kpackagetool6 --type Plasma/Applet --install ./IR-MB-Terminal-Hub-v1.1.0.plasmoid
```

### روش دوم: نصب از GitHub

```bash
git clone https://github.com/Irmb7108/IR-MB-Terminal-Hub.git

cd IR-MB-Terminal-Hub

bash install.sh
```

اسکریپت نصب را با دسترسی Root اجرا نکنید.

### روش سوم: نصب دستی

```bash
kpackagetool6 --type Plasma/Applet --install ./package
```

## اضافه کردن ویجت به پنل

۱. روی پنل دسکتاپ راست‌کلیک کنید.

۲. وارد Edit Mode شوید.

۳. گزینه Add Widgets را انتخاب کنید.

۴. عبارت IR-MB Terminal Hub را جست‌وجو کنید.

۵. ویجت را روی پنل قرار دهید.

۶. از حالت ویرایش خارج شوید.

اسکریپت نصب به‌صورت خودکار چیدمان پنل شما را تغییر نمی‌دهد.

## نحوه استفاده

| عملیات | عملکرد |
|--------|--------|
| کلیک چپ | باز و بسته کردن منو |
| کلیک وسط | اجرای Alacritty |
| انتخاب ترمینال | اجرای ترمینال انتخاب‌شده |
| حرکت ماوس | نمایش انیمیشن انتخاب |

## به‌روزرسانی

از داخل پوشه پروژه:

```bash
git pull --ff-only

bash install.sh
```

## حذف ویجت

ابتدا ویجت را از پنل حذف کنید.

```bash
bash uninstall.sh
```

یا:

```bash
kpackagetool6 --type Plasma/Applet --remove org.irmb.terminalhub
```

حذف ویجت باعث حذف برنامه‌های ترمینال نمی‌شود.

## ساخت فایل قابل نصب

برای ساخت بسته به Python 3 نیاز دارید.

```bash
bash build.sh
```

فایل‌های خروجی:

```text
dist/
├── IR-MB-Terminal-Hub-v1.1.0.plasmoid
└── IR-MB-Terminal-Hub-v1.1.0.plasmoid.sha256
```

## محدودیت‌های نسخه فعلی

- مسیر اجرایی ترمینال‌ها از قبل تعریف شده است.
- ترمینال‌های نصب‌نشده همچنان در منو نمایش داده می‌شوند.
- میانبر کلیک وسط به Alacritty اختصاص دارد.
- برای اجرای برنامه‌ها به نشست کاربری systemd نیاز است.

## برنامه‌های آینده

- تشخیص خودکار ترمینال‌های نصب‌شده
- امکان اضافه و حذف ترمینال‌ها
- انتخاب ترمینال پیش‌فرض
- تغییر رنگ‌بندی
- تنظیمات اختصاصی ویجت
- منوی راست‌کلیک
- انتشار در KDE Store

## پروژه‌های دیگر

- [تنظیمات شخصی Arch Linux](https://github.com/Irmb7108/dotfiles)
- [تنظیمات Neovim](https://github.com/Irmb7108/nvim)

## مجوز

این پروژه تحت مجوز GPL-3.0-or-later منتشر می‌شود.

برای اطلاعات بیشتر فایل [LICENSE](LICENSE) را مطالعه کنید.

---

<div align="center">

### IR-MB // RED PROTOCOL

طراحی و توسعه توسط [IR-MB](https://github.com/Irmb7108)

`Hello, friend.`

</div>
