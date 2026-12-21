---
name: ui
description: Build a new Flutter page or refine an existing screen's UI without changing logic. Use for any layout, styling or page work.
---
Task: $ARGUMENTS

1. Read docs/UI_KIT.md, the target page (or the reference page), and the view model/state it uses.
2. Reply with a short plan, then wait for my OK:
   - layout from top to bottom
   - widgets to reuse
   - data and actions, each mapped to a real member (file:line)
   - anything missing or unclear, as questions
   For a tiny change (spacing, color, text), skip the plan and just do it.
3. Implement only what was approved.
4. Cover the loading, empty, error and success states that the state already exposes. Ask if one is missing.
5. Run `dart format` and `flutter analyze`, then check `git diff --stat` for files outside the UI.
6. Report in under 5 lines.
