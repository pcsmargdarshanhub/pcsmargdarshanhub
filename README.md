# PCS Margdarshan · BPSC की संपूर्ण तैयारी, एक ही जगह

A free study site for the BPSC (Bihar Public Service Commission) prelims, in Hindi and English. It is a set of plain files, ready to host free on GitHub Pages, with optional accounts (Supabase) so each student's progress is saved and follows them to any device.

## What is in it

- **Year-wise previous-year papers**, 56th–59th (2015) to 71st (2025), every question in Hindi and English with the answer and a solution (concept, explanation, why the other options are wrong, a tip), in Hindi and English. Practise one question at a time or as a list, or sit a paper in **exam mode** with its own time and marking (no negative marking up to the 67th, one-fourth of a mark in the 68th, one-third from the 69th; five options where the paper had them). Questions BPSC deleted are shown as "Deleted by BPSC / no correct option" and carry no marks.
- **Chapter-wise practice**: subject → chapter → every previous-year question of that chapter, newest paper first, with a paper filter and a timed test from the selection.
- **Full mock tests** in the latest pattern (150 questions, 120 minutes, one-third negative marking) on a computer-based-test screen: timer, question palette (a drawer on phones), mark for review, save and next, Hindi/English switch, keyboard shortcuts.
- **Results** with score, accuracy, time per question, a subject-wise table, solutions in both languages, the source of each mock question, and a retest of wrong answers.
- **My progress**, **Revise** (wrong and saved questions) and **Exam analysis** (subject and chapter share per paper, most asked chapters).
- A **हिन्दी / English** switch for the whole site (remembered; Hindi first), light and dark themes, and a layout made for phones.
- **Accounts** (sign up with name and district, sign in, sign out, password reset). Without accounts set up, the site still works and keeps progress in the browser.

## Credits

Prepared with the help of Claude Duet, Anthropic's assistant.

## Files

| Path | What it is |
|---|---|
| `index.html` | The whole site (HTML, CSS and JavaScript in one file) |
| `config.js` | Your Supabase project URL and public key, and the `requireLogin` switch |
| `data/index.json` | List of papers and mocks, chapter lists and counts |
| `data/exams.json` | The exams offered (BPSC now) |
| `data/pyq/` | One file per previous-year paper |
| `data/mock/` | One file per mock test |
| `fig/` | Figures used by questions |
| `vendor/supabase.js` | Supabase JavaScript client (MIT licence in `vendor/`) |
| `supabase/schema.sql` | The progress table and its security rules |
| `supabase/visitor-stats.sql` | The page-visit counter table |
| `supabase/students.sql` | A query that lists students who signed up (for you only) |
| `.nojekyll` | Tells GitHub Pages to serve the files as they are |

## Set it up (about 30 minutes)

You need a GitHub account (`pcsmargdarshanhub`) and a Supabase account. No programs need to be installed: everything is done in the web browser.

### 1. Secure your accounts first
1. **GitHub:** Settings → Password and authentication → turn on two-factor authentication.
2. **Supabase:** create an account at supabase.com (signing in with GitHub is simplest), then turn on multi-factor authentication in your account's security settings.

### 2. Create the repository
1. Sign in to GitHub as `pcsmargdarshanhub`.
2. Press **+** (top right) → **New repository**.
3. Repository name: `pcsmargdarshanhub`. Choose **Public** (GitHub Pages is free for public repositories). Tick **Add a README file** so the repository is not empty, and press **Create repository**.

### 3. Upload the site files (no git needed)
1. In the repository, press **Add file → Upload files**.
2. Drag in everything from this folder, keeping the folders: `index.html`, `config.js`, `README.md`, `.nojekyll`, and the folders `data`, `fig`, `vendor` and `supabase`. When asked, replace the README that GitHub made.
3. Write a short message such as "PCS Margdarshan site" and press **Commit changes**.

Limits of the web uploader:
- **25 MB per file.** Every file here is far smaller (the largest paper file is under 0.5 MB, and `vendor/supabase.js` is about 220 KB).
- **100 files per upload.** If you ever have more files than that, upload folder by folder: first the files at the top level, then press **Add file → Upload files** again and drag in the `data` folder, then `fig`, then `vendor` and `supabase`. Dragging a folder keeps its name, so the files land in the right place.
- `.nojekyll` starts with a dot, so your computer may hide it. If it is hidden, create it on GitHub instead: **Add file → Create new file**, name it `.nojekyll`, leave it empty and commit.
- Some browsers do not upload a dragged folder. Then open the folder on GitHub (for example **Add file → Create new file**, type `data/` to make the folder) or use a different browser (Chrome and Edge work).

### 4. Turn on GitHub Pages
1. In the repository open **Settings → Pages**.
2. Under **Build and deployment**, set **Source** to **Deploy from a branch**, choose **main** and **/ (root)**, and press **Save**.
3. After a minute or two the site is live at `https://pcsmargdarshanhub.github.io/pcsmargdarshanhub/`. Open it: the site already works, with progress kept in the browser and a small notice that accounts are not set up yet.

### 5. Create the Supabase project
1. In Supabase press **New project**. Pick the free plan, a name such as `pcs-margdarshan`, and the region **South Asia (Mumbai)**.
2. Set a strong database password and keep it in your password manager. The site never needs it.
3. When the project is ready, open **SQL Editor → New query**, paste all of `supabase/schema.sql`, and press **Run**. It should finish with "Success. No rows returned".
4. Open **New query** again, paste all of `supabase/visitor-stats.sql`, and press **Run**.

### 6. Tell Supabase where the site lives
In Supabase open **Authentication → URL Configuration**:
1. **Site URL:** `https://pcsmargdarshanhub.github.io/pcsmargdarshanhub/`
2. **Redirect URLs:** press **Add URL** and add the same address, `https://pcsmargdarshanhub.github.io/pcsmargdarshanhub/`. (You may also add `https://pcsmargdarshanhub.github.io/pcsmargdarshanhub/**` so that any page of the site is accepted.)

Without this, the confirmation and password-reset links in emails will not come back to your site.

### 7. Check the email settings
In **Authentication → Sign In / Providers → Email**, keep **Confirm email** on and set the minimum password length to 8 or more. Supabase's built-in email sender allows only a few emails an hour and is meant for testing; before you open the site to many students, add your own SMTP sender under **Authentication → Emails → SMTP settings**.

### 8. Put the keys in `config.js`
1. In Supabase open **Project Settings → API Keys** (the Project URL is under **Project Settings → Data API**, or on the project's home page).
2. In your GitHub repository open `config.js` and press the pencil (**Edit this file**).
3. Paste the **Project URL** between the quotes of `supabaseUrl: ''`, and the **publishable key** (or the legacy **anon public** key) between the quotes of `supabaseAnonKey: ''`.
4. Press **Commit changes**. The site picks up the change within a minute or two.
5. Never paste the **secret** key or the **service_role** key anywhere in this repository. Those keys bypass the security rules. The publishable key is designed to be public; the rules in `schema.sql` are what protect each student's data.

### 9. Test sign-up
1. Open the site, press **साइन इन / Sign in → Create account**, fill in name, district, email and password, and confirm the email from the link that arrives.
2. Sign in, take a short chapter test, then sign in on your phone: the result should be there.
3. In Supabase, **Table Editor → pcsm_progress** shows one row per student, and **pcsm_page_views** counts visits.
4. To see who signed up, run `supabase/students.sql` in the SQL Editor.

## Settings

- `requireLogin: true` (the default): once Supabase is set up, visitors sign in before tests, **Check answer** and solutions, and to see results, progress and revision. Reading the questions, the chapter lists and the analysis stays open. Set it to `false` to make everything open with sign-in optional.
- While `supabaseUrl` and `supabaseAnonKey` are empty, accounts are off: everything is open, progress is kept in the browser, and a small notice says so.
- The answers and solutions are in the public files under `data/`, so the sign-in requirement is a convenience for students (progress on every device), not a lock on the content.

## How saving works

- Progress is saved in the browser at once and sent to the account about 1.5 seconds after each change.
- When someone signs in, what they did in that browser before signing in is merged into their account: the newest answer to each question wins, and test histories are combined (the last 30 are kept).
- Signing out removes the progress from that browser; it stays in the account.
- **Account → Delete my saved progress** removes a student's saved progress. To remove a student completely, delete them in Supabase under **Authentication → Users**; their progress row is deleted with them.
- **My progress → Save backup file** keeps a copy on the device, with or without an account.

## Updating the questions

The site is built from the question files by `build.py` (in the `site-build` folder, next to `data/`, `mocks/` and `fig/`):

```
python3 site-build/build.py
```

It merges the two halves of each paper and mock into one file, copies only the figures in use, writes `data/index.json`, and puts the finished site in `site/`. Run it again whenever the question files change, then upload the changed files under `data/` (and `fig/`, if new figures were added) the same way as in step 3. A mock test that is not finished yet is shown with the number of questions ready and a time in proportion.

**Adding another PCS exam later:** put its files in their own folder, for example `data/uppsc/` (with its own `index.json`, `pyq/` and `mock/`), and add a line for it to `data/exams.json`, for example `{"id":"uppsc","en":"UPPSC","hi":"यूपीपीएससी","base":"data/uppsc/"}`. The exam menu at the top of the site then offers it.

## Things to know

- **Free plan pauses:** Supabase pauses free projects after about a week with no activity. The site still opens, but sign-in fails until you press **Restore** in the Supabase dashboard.
- **Preview on your computer:** the site loads its data with `fetch`, so open it through a local web server, not by double-clicking the file. In this folder run `python3 -m http.server 8000` and open `http://localhost:8000/`. To sign in there too, add `http://localhost:8000/**` to the Redirect URLs.
- **Content:** the question papers are published by BPSC; the solutions and the mock tests were written for this site. The site is not affiliated with the Commission.
- **No trackers:** the site loads nothing from other websites. The only outside service is your own Supabase project.
