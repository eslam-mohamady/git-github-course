# الكابستون (نسخة Laravel): سير العمل الكامل على مشروع Laravel
# فيتشر كوبونات خصم في تطبيق طلبات — من أول clone لحد الدمج والإصدار

# === 1) نزّل المشروع وجهّزه ===
git clone git@github.com:company/talabat.git
cd talabat
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan test                          # خضرا؟ ابدأ

# === 2) فرع الفيتشر ===
git switch main && git pull
git switch -c feature/cart-coupons

# === 3) commits صغيرة بالـ Conventional Commits ===
php artisan make:model Coupon -m          # model + migration
git add app/Models/Coupon.php database/migrations/
git commit -m "feat: add coupon model and migration"

# منطق الخصم في Service لوحده
git add app/Services/CouponService.php
git commit -m "feat: calculate coupon discount in service"

git add tests/Feature/CouponTest.php
git commit -m "test: cover coupon application flow"

# === 4) نضّف الكود قبل الرفع ===
./vendor/bin/pint                         # تنسيق أوتوماتيك
git commit -am "style: apply Pint formatting"
php artisan test                          # تأكد إن كل حاجة عدّت

# === 5) اسحب main وارفع ===
git merge main                            # حل أي كونفليكت زي الدرس 5
git push -u origin feature/cart-coupons

# === 6) الـ PR ===
# عنوان: feat: cart coupons with percentage and fixed discounts
# وصف من القالب: إيه اللي اتعمل، إزاي يتجرب، الـ checklist
# الـ CI من الدرس 10 هيشتغل لوحده — لو احمر صلّح وارفع تاني

# === 7) المراجعة والدمج ===
# علّق على التعليقات بأدب، عدّل، سجّل، ارفع — الـ PR بيتحدث لوحده
# بعد الموافقة: Squash and merge من الموقع

# === 8) التنضيف والإصدار ===
git switch main && git pull
git branch -d feature/cart-coupons
git tag -a v1.1.0 -m "Release 1.1.0: cart coupons"
git push origin v1.1.0
# على GitHub: Draft a new release واكتب التغييرات
