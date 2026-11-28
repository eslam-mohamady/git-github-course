# الدرس 12: السيناريو الكامل — يوم شغل حقيقي من الأول للآخر
# انضميت لشركة جديدة ومطلوب منك خاصية بحث في تطبيق Laravel

# === 1) نزّل المشروع وجهّز بيئتك ===
git clone git@github.com:company/talabat.git
cd talabat
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan test                 # تأكد إن كل حاجة خضرا قبل ما تبدأ

# === 2) ابدأ من آخر نسخة واعمل فرع واضح ===
git switch main
git pull
git switch -c feature/product-search

# === 3) اشتغل بـ commits صغيرة ومعبرة ===
# كود → git status → git diff → git add → git commit
git add app/Http/Controllers/SearchController.php
git commit -m "feat: add product search controller"
git add resources/views/search.blade.php routes/web.php
git commit -m "feat: add search view and route"

# === 4) باج عاجل في النص؟ stash وانقل ===
git stash
git switch main
git switch -c fix/checkout-crash
# صلّح، سجّل، ارفع، وافتح PR للإصلاح
git push -u origin fix/checkout-crash
# بعد ما يتدمج، ارجع لشغلك:
git switch feature/product-search
git stash pop

# === 5) اسحب main قبل الرفع (تقليل كونفليكت) ===
git merge main

# === 6) ارفع وافتح PR ===
git push -u origin feature/product-search
# عنوان: feat: add product search
# وصف من 02-pr-template.md — وجهّز نفسك لتعليقات المراجعة

# === 7) تعديلات المراجعة ===
# عدّل، سجّل commit جديد، ارفع — الـ PR بيتحدث لوحده
git commit -am "fix: handle empty search query"
git push

# === 8) بعد الموافقة: Squash and merge من الموقع ===
git switch main
git pull
git branch -d feature/product-search

# === 9) الطوارئ ===
# عملت reset --hard بالغلط؟ git reflog وارجع للـ hash
# مش عارف أنهي commit كسر المشروع؟ git bisect
# عدلت وعايز تتراجع؟ git restore — ولو اتبعت: git revert
