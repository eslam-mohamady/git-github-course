# الدرس 6: الربط بـ GitHub — remote وpush وpull وclone وSSH

# === اعمل repository فاضي على github.com (من غير README) وبعدين اربطه ===
git remote add origin git@github.com:your-username/my-project.git   # بدّل your-username باسم حسابك
git remote -v                  # تأكد من الربط
# origin = الاسم الافتراضي للـ remote

# === أول رفع ===
git push -u origin main        # علامة u بتربط الفرع المحلي بالبعيد — بعدها push بس
git push                       # المرات الجاية

# === السحب والنسخ ===
git pull                       # اسحب آخر تعديلات زمايلك وادمجها
git clone git@github.com:your-username/my-project.git   # نزّل مشروع كامل بتاريخه

# === SSH بدل HTTPS (مرة واحدة وريح دماغك) ===
ssh-keygen -t ed25519 -C "your-email@example.com"   # حط إيميلك إنت
# دوس Enter على الأسئلة — ويفضل تحط passphrase
# هيتعمل ملفين: id_ed25519 (سري — ممنوع يتبعت لحد) و id_ed25519.pub (العام)
cat ~/.ssh/id_ed25519.pub      # انسخ المحتوى
# GitHub ثم Settings ثم SSH and GPG keys ثم New SSH key والصق
ssh -T git@github.com          # رسالة ترحيب باسمك = كله تمام

# === الـ fork ===
# نسخة شخصية من مشروع غيرك على حسابك — لما مفيش عندك صلاحية كتابة
# fork من الموقع، clone لنسختك، اشتغل، push، وبعدين Pull Request للمشروع الأصلي
