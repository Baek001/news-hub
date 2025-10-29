# Repository Guidelines

This guide helps contributors work consistently across the project. If something differs locally (e.g., a specific toolchain), prefer scripts and configs in the repo over ad‑hoc commands.

## Project Structure & Module Organization
- App code in `src/`; shared utilities in `src/lib/`.
- Tests in `tests/` (unit) and `src/**/__tests__/` (JS/TS) or `tests/` (Python).
- Static assets in `public/` or `assets/`.
- Automation in `scripts/`; CI in `.github/workflows/`.
- Config lives next to code: e.g., `src/config/`, `*.config.*`, `.env*`.

## Build, Test, and Development Commands
- Install deps (Node): `npm ci` (or `pnpm i --frozen-lockfile` / `yarn --frozen-lockfile` if lockfile exists).
- Dev server (Node): `npm run dev`.
- Build (Node): `npm run build`; preview if available: `npm run preview`.
- Python setup: `python -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt`.
- Tests: `npm test` (Jest/Vitest) or `pytest -q` (Python). Use repo scripts when present.

## Coding Style & Naming Conventions
- Indentation: 2 spaces (JS/TS), 4 spaces (Python). Keep lines ≤ 100 chars (JS/TS) or 88 (Python).
- Prefer lower‑kebab for files (`news-card.tsx`), PascalCase for components/classes, camelCase for variables.
- Run formatters/linters before commit: `npm run lint && npm run format` or `ruff/black` if Python.

## Testing Guidelines
- Name tests by feature: `*.test.ts` / `*.spec.ts` or `test_*.py`.
- Cover core logic and error paths; target ≥80% coverage if a coverage script exists (`npm run coverage` or `pytest --cov`).
- Keep tests deterministic; mock network/IO. Place fixtures in `tests/fixtures/`.

## Commit & Pull Request Guidelines
- Commits: use Conventional Commits if present (e.g., `feat: add article feed`); otherwise, imperative mood and scoped (`docs(readme): clarify setup`).
- PRs: include purpose, linked issues (e.g., `Closes #123`), screenshots for UI, and notes on testing. Ensure CI is green and checks pass locally.

## Security & Configuration Tips
- Do not commit secrets. Use `.env` and add a sanitized `./.env.example`.
- Pin dependencies via lockfiles. Review high‑risk upgrades separately.
- Validate/escape external input; avoid logging PII.

