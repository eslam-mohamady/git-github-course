# الدرس 8: GitHub Flow عمليًا — فيتشر من الأول للآخر
# السيناريو: مطلوب صفحة بروفايل جديدة

git switch main
git pull                                # ابدأ من آخر نسخة دايماً
git switch -c feature/profile-page

# اشتغل وسجّل commits صغيرة
git add .
git commit -m "feat: add profile page route and controller"
git add .
git commit -m "feat: add profile page view"

# ارفع وافتح PR
git push -u origin feature/profile-page
# على GitHub: Compare & pull request → عنوان ووصف واضحين

# لو main اتقدم وإنت شغال (زميلك دمج حاجة):
git switch feature/profile-page
git merge main                          # اسحب main في فرعك وحل أي كونفليكت
git push

# بعد الموافقة والدمج (Squash and merge من الموقع):
git switch main
git pull
git branch -d feature/profile-page      # امسح الفرع المحلي
