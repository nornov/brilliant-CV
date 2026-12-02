# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Brilliant CV is a Typst package for creating modular, multilingual CVs and cover letters. It's published to the Typst Universe at `@preview/brilliant-cv`.

## Writing style: ASD-STE100

Write text for the user in ASD-STE100 Simplified Technical English. This includes chat answers, status reports, step lists, commit messages, issue and PR text, and documentation.

- Write a procedural sentence (a step) in 20 words or fewer. Write a descriptive sentence in 25 words or fewer.
- Use the active voice. Start a step with a verb in the imperative.
- Write one instruction per sentence. Write one topic per paragraph.
- Use simple, approved words. Use one word for one meaning.
- Copy technical names exactly. Do not paraphrase them. Technical names include variables, functions, flags, commands, file paths, environment variables, error codes, and API fields.
- Use the same rules when you write in a different language.
- Do not change code, command output, quotations, or test fixtures.

Do not use these rules for text that a reader sees as the user's own voice. Examples are comments posted on GitHub, social media posts, and blog posts. Uniform sentence rhythm makes this text look machine-written.

Also do not use them for CV and cover letter content (`template/modules_*`, `brilliant-cv/modules_*`, letters). That text is the user's own voice.

## Development Commands

All commands use `just` (task runner). Run `just` to see available commands.

```bash
just link     # Required before development - registers local package with Typst
just dev      # Watch mode with auto-cleanup on exit
just build    # Compile template/cv.typ to temp/cv.pdf
just open     # Build and open PDF
just unlink   # Restore to using upstream package version
just reset    # Unlink + clean artifacts
```

Manual compilation:
```bash
typst compile template/cv.typ temp/cv.pdf
typst compile cv.typ --input language=fr  # Override language via CLI
```

**Important**: Always run `just link` before local development. Typst cannot resolve `@preview/brilliant-cv` imports without this step.

## Architecture

### Directory Structure

- `src/` - Core package code (this is what gets published)
  - `lib.typ` - Package entry point, exports `cv()` and `letter()` functions
  - `cv.typ` - CV header, footer, sections, and entry components
  - `letter.typ` - Cover letter layout
  - `utils/` - Language detection, styles, keyword injection

- `template/` - User-facing starter project (what users get from `typst init`)
  - `cv.typ`, `letter.typ` - Entry points that import from the package
  - `metadata.toml` - Central configuration (colors, fonts, personal info, language)
  - `modules_<lang>/` - Content files per language (professional.typ, education.typ, etc.)

### Key Patterns

**Configuration-driven**: All customization goes through `metadata.toml`. Document new TOML keys when adding them.

**State management**: `cv-metadata` Typst state variable holds metadata to avoid passing it to every function.

**Backward compatibility**: When renaming parameters, support both old (camelCase) and new (kebab-case) names using the aliasing pattern in `src/lib.typ`. Never remove parameters without deprecation.

**Language handling**: Language is set in `metadata.toml` or overridden via `--input language=xx`. Non-Latin languages (zh, ja, ko, ru) trigger different font handling.

## Claude Code Skill Workflows

This repository ships workflow skills under multiple discovery paths. Claude Code (claude.ai/code) should read skill manifests before editing any source files.

- `.claude/skills/typst-author/SKILL.md` (preferred)
  - Use for Typst markup, packages, layout, and in-repo .typ files.
  - Workflow: inspect docs in `docs/`, edit in place, validate with `just build`/`typst compile`.

- `.claude/skills/resume-tailor/SKILL.md` (preferred)
  - Use for updating CV content in `brilliant-cv/modules_*` and `template/modules_*` with data-engineering role tailoring.
  - Workflow: keep facts unchanged (dates, employer names) while aligning bullets and tags to job descriptions.

- `.claude/skills/job-description-analyzer/SKILL.md` (preferred)
  - Use for analyzing JD text, extracting hard/soft skills, and generating match+application strategies.
  - Workflow: ingest JD, classify requirements, compare against verified profile, output structured report.

## Skill path compatibility (Claude Code)

- Legacy skill storage: `.agents/skills/` (still available for tooling that reads this path).
- Claude Code may also scan `.claude/skills/` or `.skills/` in some setups. This project mirrors skills to those locations:
  - `.claude/skills/`
  - `.skills/`

The CI copies package files to Typst's cache directory to resolve imports. Local development uses `utpm ws link` instead.

## Contribution Guidelines

- Keep `src/` backward compatible - use parameter aliasing for renames
- Update `metadata.toml` comments and README when adding new configuration options
- Use conventional commits
- Run `just build` before committing to verify compilation
- Don't commit PDFs (handled by .gitignore and pre-commit hooks)

## Development Workflow

**Git worktrees**: Use `.worktrees/` directory for isolated feature development. This keeps work separate from the main workspace while sharing the same repository.
