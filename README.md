# Sentinel Guard / حارس الهاتف

واجهة Flutter عربية باتجاه RTL لتنظيم حالة الحراسة والتنبيهات وإعدادات الاستمرارية في مكان واحد.

## ما تم إصلاحه

- استبدال محتوى `lib/main.dart` غير الصالح (كان Android Manifest XML داخل ملف Dart) بنقطة تشغيل Flutter صحيحة.
- إضافة `pubspec.yaml` وإعدادات التحليل وملفات المشروع الأساسية.
- تقسيم الواجهة إلى أربعة أقسام واضحة: **نظرة عامة، الحراسة، التنبيهات، الإعدادات**.
- إضافة حالة مركزية للحراسة والتنبيهات بدل تكرار الحالة داخل الشاشات.
- إضافة تنبيه تجريبي صريح لاختبار واجهة السجل، بدون الادعاء باكتشاف برمجيات خبيثة.
- إضافة رسائل شفافة توضّح الفرق بين حالة الواجهة وربط خدمة Android الحقيقية.
- إضافة اختبارات وحدات للحالة المركزية وتشغيلها ضمن GitHub Actions.

## التشغيل المحلي

بعد تثبيت Flutter:

```bash
flutter create .
flutter pub get
flutter analyze
flutter test
flutter run
```

الأمر `flutter create .` ينشئ مجلدات Android/iOS/Web القياسية التي لم تكن موجودة في المستودع الأصلي.

## بنية الكود

```text
lib/main.dart                         نقطة التشغيل
lib/app.dart                           الثيم والتنقل والحالة العامة
lib/theme/app_theme.dart               الألوان والثيم
lib/models/security_alert.dart         نموذج التنبيه
lib/state/guard_controller.dart       حالة الحراسة والتنبيهات والإعدادات
lib/widgets/app_widgets.dart          مكونات واجهة مشتركة
lib/screens/home_screen.dart           نظرة عامة
lib/screens/guard_screen.dart          إدارة الحراسة
lib/screens/alerts_screen.dart         سجل التنبيهات
lib/screens/settings_screen.dart       الإعدادات والشفافية
```

## ملاحظة أمنية

هذه النسخة تقدم واجهة وتنظيماً محلياً للحالة والتنبيهات. تشغيل حراسة حقيقية في الخلفية يحتاج ربطاً صريحاً مع `Foreground Service` وصلاحيات Android ومصدر رصد موثوق؛ لا ينبغي تقديم زر الاختبار كدليل على اكتشاف برمجيات خبيثة.

عند الدفع إلى فرع `main` أو تشغيل workflow يدوياً، يقوم GitHub Actions بتشغيل التحليل والاختبارات ثم يبني APK تجريبياً ويرفعه كـ Artifact.
