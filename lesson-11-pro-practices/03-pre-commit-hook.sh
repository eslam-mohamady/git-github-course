#!/bin/sh
# الدرس 11: Git hook — pre-commit لمشروع Laravel
# يتحط في: .git/hooks/pre-commit ويتعمله chmod +x
# بيشتغل أوتوماتيك قبل ما الـ commit يتسجل — لو رجع بخطأ، الـ commit بيتمنع

# === 1) نسّق الكود بـ Laravel Pint على الملفات المتعدلة بس ===
FILES=$(git diff --cached --name-only --diff-filter=ACM -- '*.php')
if [ -n "$FILES" ]; then
    echo "$FILES" | xargs ./vendor/bin/pint --quiet
    echo "$FILES" | xargs git add
fi

# === 2) شغّل الاختبارات السريعة ===
php artisan test --stop-on-failure
if [ $? -ne 0 ]; then
    echo "الاختبارات فشلت — الـ commit اتمنع. صلّح وجرب تاني."
    exit 1
fi

# === ملاحظات ===
# الـ hooks في .git مش بتترفع مع المشروع — عشان تشاركها مع الفريق
# استخدم أداة زي husky أو احط نسخة في المشروع وسكريبت بينسخها
# في فرق كتير بتخلي Pint في الـ pre-commit: الكود بيتنسق أوتوماتيك
# ومحدش بيتناقش في المسافات والتنسيق تاني
