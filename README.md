# كورس Git وGitHub — حزمة الأمثلة الكاملة

كل ملفات الكورس في مكان واحد: **١٢ درس** + كابستون بنسختين (PHP خام و Laravel).
كل ملف فيه تعليقات عربية بتشرح كل أمر مهم، والأوامر مكتوبة بالترتيب اللي بتشتغل بيه.

---

## أول حاجة: إيه هو Git وإيه هو GitHub؟

الناس بتخلط بينهم، وده أول حاجة لازم تتوضح:

| | Git | GitHub |
|---|---|---|
| إيه هو؟ | **برنامج** على جهازك بيسجل تاريخ كل تعديل في ملفاتك | **موقع** على الإنترنت بيرفع عليه المشروع عشان تشتغل مع الناس |
| محتاج نت؟ | لأ، بيشتغل أوفلاين | أيوه |
| بيعمل إيه؟ | بيحفظ نسخ من مشروعك، وترجع لأي نسخة وقت ما تحب | بيخزن النسخة المشتركة، وبيضيف مراجعة الكود والـ Issues والـ CI |
| مين بيعمله؟ | بتسطّبه إنت | بتعمل حساب مجاني |

**ليه أصلاً محتاجينه؟** عشان متبقاش عندك ملفات زي `project-final.zip` و`project-final-2.zip` و`project-final-آخر-واحد-خلاص.zip`. Git بيسجّل كل تعديل بحيث ترجع لأي نقطة، وتعرف مين غيّر إيه وليه.

### أهم ٥ كلمات هتسمعها كل شوية

| الكلمة | معناها ببساطة |
|---|---|
| **Repository** (ريبو) | المشروع نفسه + تاريخه. على جهازك = مجلد فيه فولدر مخفي اسمه `.git` |
| **Commit** | "حفظة" — لحظة سجّلت فيها التعديلات اللي عملتها، ومعاها رسالة بتوصفها |
| **Branch** (فرع) | نسخة موازية من المشروع بتشتغل عليها من غير ما تلمس `main` |
| **Remote** (زي `origin`) | نسخة المشروع على GitHub، مربوطة بالنسخة اللي على جهازك |
| **Push / Pull** | `push` = ارفع شغلك لـ GitHub، `pull` = اسحب شغل زمايلك من GitHub |

وفيه ٣ أماكن بتمشي بينها كل يوم:

```
مجلدك (Working Directory)  →  git add  →  سلة التجهيز (Staging)  →  git commit  →  التاريخ (Repository)
```

---

## إيه هو GitHub وإزاي تنزّل الحزمة دي؟

- المجلد اللي فيه المشروع على GitHub اسمه **Repository** ("ريبو").
- كل حفظة بتبعتها اسمها **Commit**، وليها رسالة بتوصف اللي اتغير.
- الريبو ده **عام (public)**: أي حد عنده اللينك يقدر يشوف الكود وينزّله.

### تنزيل الحزمة — اختار طريقة

**الأسهل: Download ZIP**

1. افتح صفحة الريبو على GitHub.
2. اضغط الزرار الأخضر **Code**.
3. اختار **Download ZIP**.
4. هيتنزّل ملف زي `git-github-course-main.zip` في التنزيلات. فك الضغط (كليك يمين → Extract All).
5. اشتغل من جوّه المجلد اللي اتفك، مش من جوّه ملف الـ ZIP.

**أو بـ git clone** (لو Git متسطّب عندك):

```bash
git clone https://github.com/eslam-mohamady/git-github-course.git
cd git-github-course
```

> **تحذير مهم:** المجلد ده **مش مشروع**، هو حزمة أمثلة. متعملش فيه `git init` — لأنك كده هتعمل ريبو جوه ريبو. اعمل مشروع تجريبي في مكان تاني (زي `~/projects/my-first-repo`) وجرّب عليه.

---

## ١. جهّز أدواتك (مرة واحدة)

### أ) نزّل Git

| النظام | الأمر / الخطوات |
|---|---|
| ويندوز | نزّل **Git for Windows** من [git-scm.com/downloads](https://git-scm.com/downloads) → شغّل الملف → Next لحد الآخر. بيجيب معاه **Git Bash** وهو التيرمينال اللي هنستخدمه |
| ماك | `brew install git` (أو نزّل الملف من نفس اللينك) |
| لينكس (Ubuntu) | `sudo apt update && sudo apt install git` |

اتأكد إنه اتسطّب:

```bash
git --version
```

لازم يطبع رقم نسخة، زي `git version 2.43.0`. **لو الرقم أقل من 2.23**، بعض الأوامر في الكورس (`git switch` و`git restore`) مش هتشتغل — نزّل نسخة أحدث.

### ب) اعمل حساب GitHub

من [github.com](https://github.com) — مجاني. اختار اسم مستخدم واضح (بيظهر في لينك مشاريعك، فخليه محترم).

### ج) نزّل محرر كود

**VS Code** من [code.visualstudio.com](https://code.visualstudio.com) — مجاني، وفيه دعم Git جاهز (بيوريك التعديلات بالألوان وتقدر تعمل commit من جوّاه).

### د) عرّف Git بنفسك (مهم جدًا)

Git بيكتب اسمك وإيميلك على كل commit. لازم تضبطهم قبل أول commit، وإلا هيقولك:

```
*** Please tell me who you are.
```

```bash
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

- اكتب **اسمك وإيميلك إنت** — الإيميل يفضل يكون نفسه المسجل في حساب GitHub عشان الـ commits تتنسب ليك.
- **مش عايز إيميلك الحقيقي يظهر في تاريخ عام؟** GitHub بيديك إيميل بديل بيحافظ على نسبتك لحسابك من غير ما تكشف إيميلك: من GitHub → Settings → Emails → فعّل **Keep my email addresses private**، وهتلاقي إيميل شكله `12345678+your-username@users.noreply.github.com` — استخدمه في `user.email`.

### هـ) إعدادات تظبطها من أول يوم

```bash
git config --global init.defaultBranch main     # main بدل master القديم
git config --global core.editor "code --wait"   # VS Code كمحرر لرسايل الـ commit الطويلة
git config --global core.autocrlf true          # ويندوز بس: يظبط نهايات الأسطر
```

> على ماك/لينكس سيب `core.autocrlf` زي ما هو (أو `input`). الأمر ده خاص بمشكلة اختلاف نهايات الأسطر بين ويندوز والأنظمة التانية.

اتأكد من كل حاجة:

```bash
git config --list
```

---

## ٢. إزاي تستخدم الملفات دي؟

**الملفات دي مش سكريبتات بتتنفذ مرة واحدة.** دي مرجع عملي:

- اقرأ كل ملف جنب الفيديو بتاع درسه.
- نفّذ الأوامر بإيدك واحد واحد على **مشروع تجريبي** في مكان تاني.
- Git بيتعلم بالإيد مش بالفرجة. لو نسخت ولزقت من غير ما تجرب، هتنسى.

فيه ملفات بتخص GitHub نفسه (زي `01-pr-workflow.sh` و`03-ci.yml`) — دي خطوات بتعملها من الموقع أو ملفات تنسخها في مشروعك، مش أوامر تتنفذ في التيرمينال.

---

## ٣. الفولدرات

| الفولدر | الدرس |
|---|---|
| `lesson-01-setup-and-config` | تسطيب Git وضبط الإعدادات |
| `lesson-02-first-repo` | أول repository والدورة اليومية |
| `lesson-03-gitignore-and-undo` | gitignore والتراجع عن الغلطات |
| `lesson-04-branches` | الفروع |
| `lesson-05-conflicts-and-rebase` | الكونفليكت والـ rebase |
| `lesson-06-github-remotes` | الربط بـ GitHub وSSH |
| `lesson-07-pull-requests` | الـ Pull Requests والمراجعة |
| `lesson-08-team-workflows` | طرق شغل الفرق |
| `lesson-09-advanced-tools` | stash وcherry-pick وreflog وbisect |
| `lesson-10-github-actions` | GitHub Actions (CI) |
| `lesson-11-pro-practices` | ممارسات الفرق الاحترافية |
| `lesson-12-final-scenario` | السيناريو الكامل |
| `capstone-php` | الكابستون: مشروع PHP خام |
| `capstone-laravel` | الكابستون: مشروع Laravel |

---

## ٤. أول ١٠ دقايق: اعمل أول ريبو بإيدك

من غير ما تفتح أي ملف من الحزمة، جرّب ده عشان تحس بالدورة كاملة:

```bash
mkdir ~/my-first-repo
cd ~/my-first-repo
git init
```

`git init` بتعمل فولدر مخفي اسمه `.git` — ده **تاريخ المشروع كله**. لو مسحته، التاريخ بيضيع (ملفاتك تفضل موجودة، بس مش متسجلة).

```bash
echo "# My first repo" > README.md
git status
```

هتلاقي `README.md` باللون الأحمر ومكتوب `Untracked` — يعني Git شايفه بس مش متسجل.

```bash
git add README.md
git status
```

دلوقتي بقى أخضر و`Changes to be committed` — يعني دخل سلة التجهيز.

```bash
git commit -m "Add README"
git log --oneline
```

مبروك، عندك أول commit. من هنا ابدأ الدرس ٢ وقارن اللي عملته باللي في الملف.

### إزاي ترفعه على GitHub أول مرة

1. على GitHub: زرار **+** فوق يمين → **New repository** → اكتب الاسم → **متعملش** علامة على "Add a README" → **Create**.
2. GitHub هيعرض لك أوامر جاهزة، وهي نفسها:

```bash
git remote add origin git@github.com:your-username/my-first-repo.git   # بدّل your-username باسمك
git branch -M main
git push -u origin main
```

- `origin` هو الاسم الافتراضي للنسخة البعيدة.
- `-u` بتربط الفرع المحلي بالبعيد، فالمرات الجاية `git push` لوحدها كفاية.

### إزاي تتعامل مع SSH (مرة واحدة وخلاص)

لو `push` طلب منك باسورد كل مرة، استخدم SSH:

```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```

دوس Enter على الأسئلة (ويُفضّل تحط passphrase). هيتعمل ملفين في `~/.ssh`:

- `id_ed25519` — المفتاح السري، **ممنوع يتبعت لحد أبدًا**
- `id_ed25519.pub` — المفتاح العام، ده اللي هتحطه على GitHub

```bash
cat ~/.ssh/id_ed25519.pub
```

انسخ المحتوى كله → GitHub → Settings → **SSH and GPG keys** → New SSH key → الصقه → Save. وبعدين:

```bash
ssh -T git@github.com
```

لو رد عليك برسالة ترحيب فيها اسم المستخدم بتاعك، يبقى تمام.

---

## ٥. ترتيب الدروس — ابدأ من هنا

| الدرس | الملف | هتتعلم إيه |
|---|---|---|
| ١ | `lesson-01-setup-and-config/01-first-setup.sh` | التسطيب و`git config` والأماكن التلاتة |
| ٢ | `lesson-02-first-repo/01-daily-cycle.sh` | init, status, add, commit, log, diff |
| ٣ | `lesson-03-gitignore-and-undo/` | `.gitignore` + كل أوامر التراجع |
| ٤ | `lesson-04-branches/01-branch-workflow.sh` | الفروع والدمج |
| ٥ | `lesson-05-conflicts-and-rebase/` | حل الكونفليكت + rebase |
| ٦ | `lesson-06-github-remotes/01-remotes-and-ssh.sh` | remote وpush وclone وSSH |
| ٧ | `lesson-07-pull-requests/` | دورة الـ PR + قالب الوصف |
| ٨ | `lesson-08-team-workflows/` | GitHub Flow مقابل Git Flow مقابل Trunk |
| ٩ | `lesson-09-advanced-tools/01-stash-cherrypick-reflog-bisect.sh` | أدوات الإنقاذ |
| ١٠ | `lesson-10-github-actions/01-ci.yml` | CI بيشغّل الاختبارات لوحده |
| ١١ | `lesson-11-pro-practices/` | CODEOWNERS، رسايل الـ commits، hooks، الإصدارات |
| ١٢ | `lesson-12-final-scenario/01-full-scenario.sh` | يوم شغل حقيقي من الأول للآخر |

### ملفات محتاجة مكان معين في مشروعك

| الملف | مكانه الصح |
|---|---|
| `lesson-03-gitignore-and-undo/01-laravel.gitignore` | `.gitignore` في جذر المشروع |
| `lesson-07-pull-requests/02-pr-template.md` | `.github/pull_request_template.md` |
| `lesson-10-github-actions/01-ci.yml` | `.github/workflows/ci.yml` |
| `lesson-11-pro-practices/01-CODEOWNERS` | `.github/CODEOWNERS` (من غير امتداد) |
| `lesson-11-pro-practices/03-pre-commit-hook.sh` | `.git/hooks/pre-commit` وبعدها `chmod +x .git/hooks/pre-commit` |
| `capstone-php/01-plain-php.gitignore` | `.gitignore` في مشروع PHP |
| `capstone-laravel/01-laravel.gitignore` | `.gitignore` في مشروع Laravel |
| `capstone-php/03-ci.yml` و `capstone-laravel/03-ci.yml` | `.github/workflows/ci.yml` |

> **ملحوظة:** ملفات الـ `.yml` دي ملفات GitHub Actions — بتشتغل بس لما تكون في مجلد `.github/workflows/` جوه ريبو على GitHub. لو نسختها في مشروعك محليًا من غير ما ترفع، مش هيحصل أي حاجة.

---

## ٦. الكابستون

فيه كابستون بنسختين، كل واحد سيناريو كامل من أول `init` لحد أول Release:

| النسخة | السيناريو | الملفات |
|---|---|---|
| `capstone-php` | مشروع مكتبة PHP صغيرة (حساب درجات) | `.gitignore` + workflow كامل + CI |
| `capstone-laravel` | فيتشر كوبونات خصم في تطبيق طلبات | `.gitignore` + workflow كامل + CI بـ MySQL |

ابدأ بـ `capstone-php/02-capstone-workflow.sh`: فيه ٧ خطوات مرقّمة (البداية، أول commit، فرع للفيتشر، فرع للاختبارات، الربط بـ GitHub، إصلاح باج، أول إصدار). نفّذها واحدة واحدة واقرأ التعليق فوق كل أمر.

الكابستون محتاج منك حاجتين جاهزتين قبل ما تبدأ: PHP و Composer (للكابستون الأول)، أو مشروع Laravel شغال (للتاني).

---

## ٧. مشاكل شائعة وحلولها

| المشكلة | السبب | الحل |
|---|---|---|
| `git: command not found` | Git مش متسطّب أو التيرمينال مفتوح قبل التسطيب | سطّبه، واقفل التيرمينال وافتحه من جديد |
| `*** Please tell me who you are` | مضبطتش الاسم والإيميل | `git config --global user.name` و`user.email` |
| `fatal: not a git repository` | إنت في فولدر مش فيه `.git` | `cd` لمجلد المشروع، أو `git init` لو المشروع جديد |
| `Permission denied (publickey)` | SSH key مش متسجل على GitHub | `ssh -T git@github.com` وجرّب، وتأكد إن المفتاح العام اتلزق في Settings |
| `Updates were rejected because the remote contains work you do not have` | على GitHub فيه commits مش عندك | `git pull` الأول (وبعدها حل أي كونفليكت)، وبعدين `push` |
| `failed to push some refs` بعد `git commit --amend` | عدّلت commit مرفوع، فالتاريخين اختلفوا | على فرعك الخاص: `git push --force-with-lease` (مش `--force`)، ومتعملهاش على `main` |
| دخلت في وضع `detached HEAD` | عملت `checkout` على commit مش فرع | لو عايز تحتفظ بالشغل: `git switch -c branch-name`، ولو مش عايز: `git switch main` |
| الكونفليكت ظهر ومش عارف تعمل إيه | فرعين عدلوا نفس السطر | افتح الملف، شيل العلامات (`<<<<<<<` و`=======` و`>>>>>>>`)، اختار الكود الصح، `git add`، `git commit` — أو `git merge --abort` لو عايز تلغي |
| رفعت `.env` أو باسورد بالغلط | الملف مكانش في `.gitignore` | **غيّر الباسورد فورًا**، وبعدها `git rm --cached .env`، وبعدين نضّف التاريخ بأداة زي `git filter-repo` — الـ commit القديم لسه فيه السر |
| `warning: LF will be replaced by CRLF` | اختلاف نهايات الأسطر بين ويندوز والأنظمة التانية | `git config --global core.autocrlf true` على ويندوز |
| GitHub رفض ملف كبير (`file is 100.00 MB`) | الحد الأقصى ١٠٠ ميجا للملف | شيل الملف من التاريخ (`git filter-repo`) أو استخدم Git LFS |
| `Your branch is behind 'origin/main'` | حد رفع قبلك | `git pull` |
| مسحت commit بالغلط بـ `reset --hard` | الـ reset مش بيرجع | `git reflog` — هتلاقي الـ hash، وارجع له بـ `git reset --hard <hash>` |
| `git switch` بيقول `unknown command` | نسخة Git قديمة (أقل من 2.23) | حدّث Git، أو استخدم `git checkout -b` بدالها |

---

## ٨. قواعد ذهبية (هتتكرر في الكورس كله)

- `git status` و `git diff` قبل أي أمر خطير — هما عينيك
- commit صغير ومتكرر، كل commit يعمل حاجة واحدة
- رسالة واضحة بالإنجليزي تبدأ بفعل — ممنوع "fix" و "update"
- على جهازك بس = `reset` | اتشارك مع الفريق = `revert`
- ممنوع `amend` أو `rebase` على commits اترفعت على GitHub
- ملف `.env` مكانه في `.gitignore` دايماً — أبدًا في Git

---

## ٩. ملاحظات

- الأوامر في الحزمة دي اتجربت فعليًا على Git 2.34 في ريبوهات تجريبية (الدورة اليومية، التراجع، الفروع، الكونفليكت والـ rebase، stash وcherry-pick وreflog وbisect، والـ pre-commit hook). أوامر GitHub (push، PR، Actions، Releases) محتاجة حسابك ونت، فدي بتعملها إنت.
- كل الأسماء والإيميلات في الأمثلة (`your-username`، `your-email@example.com`، `company/talabat`) **أمثلة** — بدّلها بحسابك إنت، وإلا الأوامر هتضرب أخطاء.
- ملفات `.gitignore` في الحزمة نماذج جاهزة لمشاريع Laravel و PHP. راجعها قبل ما تعتمد عليها: أي مشروع عنده ملفات سرية خاصة بيه لازم تتحط فيها.
- الكورس ده عن Git، مش عن Laravel — أكواد PHP اللي في الكابستون أمثلة للشغل، مش شرح للغة.
