# الدرس 11: Conventional Commits — رسايل موحدة للفريق كله
# الشكل: نوع التغيير + علامتين نقطتين + وصف قصير بفعل

# === الأنواع الأساسية ===
# feat:      فيتشر جديدة
# fix:       إصلاح باج
# docs:      توثيق بس
# style:     تنسيق كود (مسافات وفواصل — مفيش منطق اتغير)
# refactor:  إعادة تنظيم الكود من غير تغيير سلوكه
# test:      إضافة أو تعديل اختبارات
# chore:     صيانة (تحديث مكتبات، إعدادات)

# === أمثلة حقيقية من مشروع Laravel ===
git commit -m "feat: add email verification to registration"
git commit -m "fix: correct cart total when coupon applied"
git commit -m "refactor: extract payment logic to service class"
git commit -m "test: add checkout flow feature tests"
git commit -m "chore: upgrade laravel framework to 11.x"
git commit -m "docs: update API authentication section"

# === تقدر تحدد النطاق بين قوسين ===
git commit -m "fix(cart): prevent duplicate items on double click"
git commit -m "feat(auth): add social login with Google"

# === تغيير بيكسر حاجة قديمة؟ علامة تعجب + سطر توضيحي ===
git commit -m "feat(api)!: drop v1 endpoints"
# وفي جسم الرسالة: BREAKING CHANGE: /api/v1/* endpoints removed

# === ليه ده مهم؟ ===
# أدوات زي release-please بتقرا الرسايل وتولد CHANGELOG تلقائي
# وبتحدد رقم الإصدار: fix = رقم تالت، feat = رقم تاني، breaking = رقم أول
