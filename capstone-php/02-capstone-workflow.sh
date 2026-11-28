# الكابستون (نسخة PHP خام): سير العمل الكامل على مشروع PHP
# مشروع مكتبة PHP صغيرة: حساب درجات الطلاب — من أول init لحد أول Release

# === 1) البداية ===
mkdir grade-calculator && cd grade-calculator
git init
git config user.name "Your Name"            # لو مش مظبوط global من الدرس 1 (اكتب اسمك)
composer init                                 # أنشئ composer.json

# === 2) أول commit: هيكل المشروع ===
# انسخ 01-plain-php.gitignore لـ .gitignore
git add .gitignore composer.json
git commit -m "chore: initialize grade calculator project"

# === 3) أول فيتشر على فرع ===
git switch -c feature/score-average
# اكتب src/GradeCalculator.php فيه دالة average
git add src/GradeCalculator.php
git commit -m "feat: add average calculation"

# === 4) الاختبارات على فرع لوحدها ===
git switch -c feature/average-tests
composer require --dev phpunit/phpunit      # من غيره ./vendor/bin/phpunit مش موجود
# اكتب tests/GradeCalculatorTest.php
git add tests/
git commit -m "test: cover average edge cases"
git switch main
git merge feature/score-average
git merge feature/average-tests             # لو كونفليكت: حله زي الدرس 5

# === 5) الربط بـ GitHub والرفع ===
# اعمل repo فاضي على GitHub وبعدين:
git remote add origin git@github.com:your-username/grade-calculator.git   # حسابك إنت
git push -u origin main

# === 6) إصلاح باج بالدورة الكاملة ===
git switch -c fix/empty-array-crash
# صلّح، اختبر، سجّل
git commit -am "fix: return zero average for empty scores"
git push -u origin fix/empty-array-crash
# افتح PR، ادمجه Squash، وامسح الفرع

# === 7) أول إصدار ===
git switch main && git pull
git tag -a v1.0.0 -m "Release 1.0.0: average calculation"
git push origin v1.0.0
# على GitHub: Draft a new release من الـ tag
