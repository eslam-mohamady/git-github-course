# الدرس 5: Merge Conflicts — إزاي تحلها من غير رعب
# الكونفليكت = فرعين عدلوا نفس السطر من نفس الملف بطريقتين

# === اعمل كونفليكت بإيدك (تجربة تعليمية) ===
git switch -c feature/title
# عدّل سطر العنوان في resources/views/welcome.blade.php وسجّله
git add . && git commit -m "Change welcome title from feature"
git switch main
# عدّل نفس السطر بكلام مختلف وسجّله
git add . && git commit -m "Change welcome title from main"
git merge feature/title        # CONFLICT!

# === جوه الملف هتلاقي العلامات ===
# <<<<<<< HEAD
# كود فرعك الحالي
# =======
# كود الفرع الجاي من الدمج
# >>>>>>> feature/title

# === الحل: إنت تقرر الكود النهائي ===
# 1) افتح الملف واختار: نسختك / نسختهم / دمج الاتنين
# 2) امسح كل العلامات (<<<<<<< و ======= و >>>>>>>)
# 3) شغّل الاختبارات أو افتح الصفحة وتأكد إن الكود شغال
git add resources/views/welcome.blade.php   # معناها: الكونفليكت اتحل
git commit                                  # Git بيكتب رسالة الدمج لوحده

# === ضعت في النص؟ ===
git merge --abort              # يلغي الدمج كله ويرجعك زي ما كنت

# === تقليل الكونفليكت من الأساس ===
# commits وفروع صغيرة وادمج بسرعة — الفرع اللي بيعيش أسبوعين بيتراكم عليه
# اسحب main في فرعك كل يوم: git merge main (وإنت على فرعك)
# اتفقوا مين بيعدل في الملفات المشتركة
# VS Code بيوريك أزرار Accept Current / Incoming فوق كل كونفليكت
