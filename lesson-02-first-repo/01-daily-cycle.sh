# الدرس 2: أول repository والدورة اليومية
# الخمس أوامر اللي هتستخدمهم كل يوم: init status add commit log + diff

cd my-project
git init               # مرة واحدة بس لكل مشروع — بيعمل فولدر .git المخفي
                       # لو مسحت .git التاريخ كله بيضيع (ملفاتك تفضل)
                       # ملحوظة: composer create-project بيعمل init لوحده

git status             # وضع المشروع دلوقتي — اكتبه بعد كل خطوة
                       # أحمر = untracked/متعدل، أخضر = جاهز للتسجيل
                       # "nothing to commit, working tree clean" = كله متسجل

git add composer.json  # ملف واحد للـ staging
git add .              # كل التعديلات مرة واحدة
git add -u             # المتعدَّل بس (من غير الجديد)

git commit -m "Add user login"     # سجل برسالة واضحة: قصيرة، إنجليزي، فعل في الأول
# git commit          من غير -m بيفتح المحرر لرسالة أطول
# ممنوع رسايل زي "fix" أو "update" — بعد شهر ملهاش معنى

git log                # التاريخ كله (q للخروج)
git log --oneline      # كل commit في سطر
git log --oneline --graph   # شكل الفروع
git show a1b2c3        # تفاصيل commit واحد (أول حروف من الـ hash)

# === راجع تعديلاتك قبل التسجيل ===
git diff               # مفيش add لسه: الفرق عن آخر نسخة
git diff --staged      # بعد الـ add: اللي هيدخل في الـ commit
git diff app/Models/User.php   # ملف واحد بس

# === الدورة الكاملة (عشرات المرات يوميًا) ===
# عدّل → status → diff → add → commit
# commit صغير ومتكرر، كل commit يعمل حاجة واحدة بس
