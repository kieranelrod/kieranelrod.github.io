# kieranelrod.github.io

Minimal Jekyll site; layout and style adapted from [brinkerhoff.science](https://brinkerhoff.science/).
Pushing to `main` builds the site and deploys it to the `gh-pages` branch.

## Common edits

| What | Where |
| --- | --- |
| Bio / headshot | `index.html`, `assets/img/profile.jpg` |
| Publications | `_data/publications.yml` (give each a `key`) |
| Projects | `_data/projects.yml`; funders/partners and logos in `_data/supporters.yml` + `assets/img/logos/` |
| Bio citations | `{% include cite.html keys="sociability,unbiased" %}` → `[2, 4]`, numbered as on the Publications tab, linked to the DOI |
| News | `news.md`: newest month first, one item per bullet under a month heading (things from the same event share a bullet) |
| Nav tabs | `nav:` in `_config.yml` |
| CVs | replace `assets/pdf/Elrod_CV.pdf` (academic) and `assets/pdf/Elrod_CV_1page.pdf` (one page) |

"Last updated" dates (footer and CV page) come from git commit dates, so they update on their own.

## Updating the CVs from Overleaf

```sh
git clone https://git.overleaf.com/6a58e0fa992d399bda29eb41 cv-academic   # academic CV (elrod-cv-condensed.tex; elrod-cv.tex is the full master, not posted)
git clone https://git.overleaf.com/6b0ee9f30bd70f6ae72f6b6e cv-onepage    # 1-page versions (autodesk-27/, ...)
# the posted CV leaves out the phone number
(cd cv-academic && sed 's/ \$|\$ (650) [0-9-]*//' elrod-cv-condensed.tex > web.tex && latexmk -pdf web.tex) && cp cv-academic/web.pdf assets/pdf/Elrod_CV.pdf
(cd cv-onepage/autodesk-27 && latexmk -pdf autodesk-resume.tex) && cp cv-onepage/autodesk-27/autodesk-resume.pdf assets/pdf/Elrod_CV_1page.pdf
```

## Local preview

```sh
bundle install && bundle exec jekyll serve
```

## Ideas for later

Not planned yet; look here before the next redesign.

- **Projects page, faculty-style funding breakdown:** [Network Dynamics Lab, Georgia Tech](https://ndl.gatech.edu/?page_id=854) (saved Dec 2026).
  One page per research theme: a short theme summary, then a description per grant with its acknowledgment, and a
  sidebar listing each funder with program and grant number, amount, duration and title, then collaborators (faculty, students).
  Worth borrowing as the number of grants grows: theme pages, grant title and duration, named collaborators.
- **Overall site:** [S. Keshav, University of Cambridge](https://svr-sk818-web.cl.cam.ac.uk/keshav/) (saved Dec 2026).
  Home page has a short bio and profile links, then current projects, each with a plain-language paragraph and links to
  the project site, tool or code. Publications can be browsed by area or by date. Has a Research tab split into philosophy,
  current projects and completed work, plus an Advice section (reading papers, giving talks) and a blog.
