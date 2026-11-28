# الدرس 9: أدوات متقدمة بتنقذك في المواقف الصعبة

# === 1) stash — خبّي شغلك مؤقتًا ===
# المدير طلب إصلاح عاجل وإنت في نص فيتشر؟ متسجلش commit ناقص
git stash                        # شغلك اتخبّى والملفات رجعت نضيفة
git stash -u                     # مع الملفات الجديدة اللي لسه مش متتبعة
git switch main
# اصلح العاجل على فرع fix، سجّل، ارفع... وبعدين ارجع:
git switch feature/product-search
git stash pop                    # طلّع الشغل وامسحه من الدرج
git stash apply                  # طلّعه من غير ما تمسحه (أأمن لو مش متأكد)
git stash list                   # شوف المخبي
git stash drop                   # امسح عنصر من الدرج

# === 2) cherry-pick — انقل commit واحد بس ===
# صلحت باج في فرع وعايز الإصلاح في فرع الإنتاج من غير باقي الشغل
git log --oneline                # خد الـ hash بتاع الـ commit
git switch main
git cherry-pick a1b2c3           # نفس التعديل اتطبق هنا بـ commit جديد

# === 3) reflog — المنقذ من الكوارث ===
# سجل بكل حركة عملها الـ HEAD على جهازك، حتى اللي ظنيت إنه اتمسح
git reflog
# a1b2c3 HEAD@{2}: commit: Add payment method
# لقيت الشغل الضايع؟ ارجعله:
git reset --hard a1b2c3          # أو الأأمن: اعمل منه فرع
git switch -c rescue-branch a1b2c3

# === 4) bisect — لاقي الباج بالبحث الثنائي ===
# 100 commit ومش عارف أنهي واحد كسر المشروع؟
git bisect start
git bisect bad                   # النسخة الحالية بايظة
git bisect good v1.0.0           # النسخة دي كانت شغالة
# Git بينقلك لنص المدى — جرب المشروع وقوله:
git bisect good                  # أو git bisect bad — وهكذا ~7 خطوات لـ 100 commit
git bisect reset                 # ارجع لحالتك الطبيعية في الآخر
