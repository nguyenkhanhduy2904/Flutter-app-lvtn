# Flutter app rules

## Scope (most important)
- Default task is UI only. Do not change view models, repositories, services, models, state, DI, or API code.
- Routing: only add the entry a new page needs.
- If the UI needs a field, method, state or endpoint that does not exist: STOP and ask. No invented or placeholder data.
- Never guess what a variable or field means from its name. Read its definition and usages. If still unclear, ask.
- Keep behavior when restyling: same callbacks, conditions, validation, navigation, loading/error/empty handling.
- No new packages, upgrades or migrations unless I ask.

## Widgets, in this order
1. The shadcn package already in pubspec.yaml. Check its installed version's source for the API, not memory.
2. My custom widgets (see docs/UI_KIT.md).
3. Plain Flutter layout widgets (Row, Column, Padding, ListView...).
4. A new reusable widget: ask me first.

## Consistency
- Colors and text styles come from the theme. No hardcoded hex values or one-off font sizes.
- Spacing and radius follow docs/UI_KIT.md.
- Before building a page, read the reference page listed in docs/UI_KIT.md and match its structure.
- Follow the existing folder, naming and state patterns.

## Code
- Small widget classes over long build methods or helper functions.
- Use const where possible. Dispose controllers you create.
- Handle small screens, keyboard overlap, long text, and dark mode if the app has it.

## Done means
- `dart format` on changed files, `flutter analyze` adds no new issues.
- Report: files changed, any non-UI file touched (and why), open questions.

## Backend (rare)
- Only when I ask. Propose the plan and API contract first and wait for my OK.
