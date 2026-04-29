# ATS-Friendly Resume Template

A clean, minimal LaTeX resume template optimized for ATS (Applicant Tracking System) parsing.

## Why This Template

Most resumes prioritize decoration over parsing. This template does the opposite:

- One-column layout
- Standard section names
- Clean text extraction
- Minimal formatting noise
- Easy to customize and maintain

Perfect for software engineering roles where you need compatibility with ATS parsers and one source of truth.

## Preview

![Resume preview](preview/resume-preview.png)

## Template Structure

- `cv.tex` — Resume entrypoint
- `resume_content.tex` — Shared content (education, skills, experience, languages, certifications)
- `my_cv.cls` — LaTeX class file with formatting and macros
- `cv.pdf` — Generated resume

## Sections

1. Education
2. Technical Skills
3. Professional Experience
4. Languages
5. Certifications

## Build

Generate resume:

```bash
latexmk -pdf -interaction=nonstopmode cv.tex
```

Clean LaTeX artifacts:

```bash
latexmk -c cv.tex
```

## Customize

### Content

Edit `resume_content.tex` with available macros:

- `\educationentry`
- `\experienceentry`
- `\projectentry`
- `\skillgroup`
- `\resumeitem`

### Contact Info

Edit the header in `cv.tex`:

```tex
\resumeheader{Name}{email@example.com}{\href{https://portfolio.site}{portfolio.site}}{\href{https://linkedin.com/in/handle}{handle}}{+123456789}
```

### Formatting

Edit `my_cv.cls` for spacing, fonts, and layout adjustments.

## Design Principles

This template intentionally avoids:

- Photos or icons
- Multi-column layouts
- Tables and decorative boxes
- Non-standard section names

The goal is simple: a parser should be able to read the entire resume as plain text, top to bottom, without confusion.

## Philosophy

- **ATS-first**: Optimized for resume scanning systems
- **Maintainable**: Single source of truth, easy to update
- **Professional**: Clean formatting without visual clutter
