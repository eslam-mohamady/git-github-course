# الدرس 7: الـ Pull Request — دورة الشغل الجماعي
# الـ PR مش أمر Git — ده خاصية في GitHub: طلب مراجعة ودمج من الفريق

# === 1) اشتغل على فرع وارفعه ===
git switch -c feature/user-login
# سجّل commits صغيرة ومعبرة
git push -u origin feature/user-login

# === 2) على GitHub: زرار Compare & pull request ===
# العنوان: واضح وقصير — "Add user login with email verification"
# الوصف: إيه اللي اتعمل، وليه، وإزاي يتجرب — شوف 02-pr-template.md

# === 3) المراجعة ===
# المراجع بيقرا سطر بسطر وبيعلق على أي سطر
# رد بأدب، ولو محتاج تعديل: عدّل وسجّل commit وارفع — الـ PR بيتحدث لوحده

# === 4) الدمج — تلات أنواع ===
# Merge commit:      بيحافظ على كل التاريخ زي ما هو
# Squash and merge:  كل commits الفرع بتتلخص في commit واحد نضيف (الأشهر)
# Rebase and merge:  commits بتتنقل فوق main من غير commit دمج

# === 5) بعد الدمج ===
# امسح الفرع من GitHub (زرار Delete branch) ومن جهازك:
git switch main
git pull
git branch -d feature/user-login
