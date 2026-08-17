# طور نفسك - مدونة تعليمية

مدونة تعليمية عربية متخصصة في العمل على الإنترنت وربح المال وتطوير الذات والتسويق الرقمي.

## الميزات

- واجهة عربية كاملة (RTL) بتصميم متجاوب
- لوحة تحكم إدارية شاملة
- إدارة المقالات والتصنيفات
- نظام التعليقات
- إعدادات SEO
- إدارة الوسائط
- نظام المستخدمين والأدوار
- دعم التحليلات


## 📸 Screenshots - لقطات الشاشة

### 🏠 Main Page & Content Display - الصفحة الرئيسية والمدونة
![Main Page](./Assetmg/mainpage.png)
![Blog Main Page](./Assetmg/anotherpage.png)

### 📊 Admin Dashboard - لوحة التحكم الرئيسية
![Admin Dashboard](./Assetmg/admindashboard.png)

### ✍️ Article Management & Editor - إدارة وتعديل المقالات
![Article List](./Assetmg/followblog.png)
![Article Editor](./Assetmg/blogpage.png)
![Single Article View](./Assetmg/insertpage.png)

### 💬 Comments Moderation - إدارة التعليقات
![Comments Page](./Assetmg/comments%20page.png)

### ⚡ Performance & Settings - إعدادات الأداء والنظام
![Performance Settings](./Assetmg/perfomancepage.png)


## التقنيات

- **Backend:** PHP 7.4+
- **Database:** MySQL / MariaDB
- **Frontend:** React (bundle مُعد مسبقاً)
- **الخادم:** PHP built-in server

## التثبيت والاستخدام

### 1. استنساخ المشروع

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git
cd YOUR_REPO
```

### 2. إعداد قاعدة البيانات

- أنشئ قاعدة بيانات جديدة في MySQL
- استورد ملف `database.sql`

```bash
mysql -u root -p your_database < database.sql
```

### 3. تكوين الاتصال بقاعدة البيانات

أنشئ ملف `db.local.php`:

```php
<?php
$DB_HOST = '127.0.0.1';
$DB_NAME = 'your_database_name';
$DB_USER = 'root';
$DB_PASS = '';
```

### 4. تشغيل السيرفر المحلي

```bash
php -S 127.0.0.1:8000 router.php
```

أو باستخدام ملف التشغيل (Windows):

```cmd
start-local-server.bat
```

### 5. فتح الموقع

افتح المتصفح على:

```
http://127.0.0.1:8000
```

## هيكل المشروع

```
├── api/                  # واجهة برمجة التطبيقات (API)
│   └── index.php         # نقطة الدخول الرئيسية للـ API
├── assets/               # الملفات الثابتة (JS, CSS)
│   ├── app.js            # التطبيق الرئيسي
│   ├── app.css           # الأنماط
│   └── *.js              # مكونات React
├── uploads/              # الملفات المرفوعة
├── storage/              # ملفات التخزين
├── database.sql          # نسخة احتياطية لقاعدة البيانات
├── router.php            #توجيه الطلبات
├── index.php             # الصفحة الرئيسية
└── db.local.php          # إعدادات قاعدة البيانات (محلي)
```

## API Endpoints

| Method | Endpoint | الوصف |
|--------|----------|-------|
| GET | `/api/articles` | جلب المقالات |
| GET | `/api/articles/{slug}` | جلب مقال محدد |
| GET | `/api/categories` | جلب التصنيفات |
| POST | `/api/auth/login` | تسجيل الدخول |
| POST | `/api/auth/register` | إنشاء حساب جديد |

## الترخيص

هذا المشروع خاص - يُسمح فقط بالاستخدام الشخصي.
