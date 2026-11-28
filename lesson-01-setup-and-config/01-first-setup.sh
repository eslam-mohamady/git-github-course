# الدرس 1: تسطيب Git وضبط الإعدادات
# Git = برنامج على جهازك بيسجل تاريخ كل تعديل
# GitHub = موقع بنرفع عليه المشروع عشان نشتغل مع الناس

# === التسطيب ===
# ويندوز: نزّل Git for Windows من git-scm.com ودوس Next لحد الآخر (هياخد معاه Git Bash)
# ماك:      brew install git
# لينكس:    sudo apt install git

git --version          # لو ظهر رقم النسخة يبقى كله تمام

# === عرّف Git بنفسك (بيتكتب على كل commit) ===
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
# مهم: اكتب اسمك وإيميلك إنت — نفس الإيميل المسجل في حسابك على GitHub
# عشان الـ commits تتنسب لحسابك (GitHub بيربطها بالإيميل)
# لو مش عايز إيميلك الحقيقي يظهر في التاريخ العام، GitHub بيديك إيميل بديل
# شكله كده: 12345678+your-username@users.noreply.github.com
# (تلاقيه في Settings ثم Emails ثم Keep my email addresses private)

# === إعدادات تظبطها من أول يوم ===
git config --global init.defaultBranch main        # main بدل master القديم
git config --global core.editor "code --wait"      # VS Code كمحرر للرسايل الطويلة
git config --global core.autocrlf true             # ويندوز بس: نهايات الأسطر

# === تأكد من كل حاجة ===
git config --list

# === الـ 3 أماكن (احفظهم) ===
# Working Directory: الفولدر اللي بتعدل فيه عادي
# Staging Area:      سلة التجهيز قبل التسجيل (git add)
# Repository:        التاريخ الدايم (git commit)
