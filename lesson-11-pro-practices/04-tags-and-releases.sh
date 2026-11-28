# الدرس 11: الـ Tags والـ Releases — ترقيم الإصدارات

# === الـ tag علامة على commit مهم (إصدار) ===
git tag -a v1.2.0 -m "Release 1.2.0: cart coupons and order tracking"
git push origin v1.2.0           # ارفع الـ tag لـ GitHub
git tag                          # عرض كل الـ tags
git push --tags                  # ارفع كل الـ tags مرة واحدة

# === ترقيم الإصدارات Semantic Versioning: MAJOR.MINOR.PATCH ===
# v1.2.3
#   MAJOR (1): تغيير بيكسر التوافق القديم
#   MINOR (2): فيتشر جديدة متوافقة مع القديم
#   PATCH (3): إصلاحات بس

# === الـ Release على GitHub ===
# صفحة Releases ثم Draft a new release:
# 1) اختار الـ tag
# 2) عنوان الإصدار: v1.2.0
# 3) وصف التغييرات: الجديد والإصلاحات (تقدر تولده من رسايل الـ commits)
# 4) Publish — المستخدمين يقدروا ينزلوا نسخة المشروع عند الإصدار ده بالظبط
