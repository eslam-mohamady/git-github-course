# الدرس 3: التراجع عن الغلطات — إمتى تستخدم أنهي أمر

# === gitignore بيتجاهل الجديد بس! ===
# ملف اتسجل قبل كده هيفضل متتبع حتى لو كتبته في .gitignore
git rm --cached .env           # شيله من التتبع بس — بيسيبه على جهازك
git commit -m "Stop tracking .env"
# لو كان فيه باسورد اتسجل: غيّره فورًا لأنه فضل في التاريخ القديم
git check-ignore .env          # تأكد إن ملف متجاهل (لو رجّع الاسم يبقى تمام)

# === 1) عدلت ملف وعايز ترجعه لآخر commit ===
git restore app/Models/User.php
# بيمسح تعديلاتك نهائيًا — راجع بـ git diff الأول!

# === 2) عملت add بالغلط وعايز تشيله من الـ staging ===
git restore --staged app/Models/User.php
# التعديلات تفضل موجودة، بس مش جاهزة للتسجيل

# === 3) لسه عامل commit والرسالة غلط أو ناسي ملف ===
git add forgotten-file.php
git commit --amend -m "Add cart with correct message"
# قاعدة ذهبية: ممنوع amend على commit اتبعت على GitHub (بيغير الـ hash)

# === 4) git reset — الرجوع لـ commit قديم (على جهازك بس) ===
git reset --soft HEAD~1        # يلغي آخر commit ويسيب التعديلات في الـ staging
git reset --mixed HEAD~1       # الافتراضي: يسيبها في الملفات من غير add
git reset --hard HEAD~1        # خطير: يمسح كل حاجة — اعمل status الأول!
# HEAD~1 يعني commit واحد ورا — وتقدر تحط hash بدلها

# === 5) git revert — إلغاء commit اتشارك مع الفريق ===
git revert a1b2c3              # commit جديد بيعكس تأثير القديم — التاريخ سليم
# القاعدة: على جهازك = reset | اتبعت على GitHub = revert دايماً
