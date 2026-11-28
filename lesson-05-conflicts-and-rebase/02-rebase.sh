# الدرس 5: git rebase — تاريخ نضيف ومستقيم
# merge: بيحافظ على التاريخ + commit دمج
# rebase: بياخد commits فرعك ويعيد تركيبها فوق آخر main — خط مستقيم

git switch feature/cart
git rebase main                # commits بتاعك بقت فوق آخر main
# لو حصل كونفليكت في النص: حله زي الدرس، وبعدين
git add .
git rebase --continue          # كمّل
git rebase --abort             # أو ارجع زي ما كنت

# === القاعدة الذهبية ===
# ممنوع rebase على commits اتبعتت على GitHub واتشاركت مع الفريق
# لأنه بيغير الـ hash — وده بيكسر شغل زمايلك
# rebase للشغل المحلي اللي لسه مترفعش بس
