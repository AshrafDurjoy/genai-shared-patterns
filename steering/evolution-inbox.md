---
inclusion: auto
name: evolution-inbox
description: "Self-evolution findings. Activates on session start."
---

# Evolution Inbox

Check `{{CONFIG_DIR}}/scripts/findings-diff.md` for NEW findings since last run.
Check `{{CONFIG_DIR}}/scripts/latest-findings.md` for full report.

On session start, if findings-diff.md has new items, mention ONCE:
"New findings from self-evolution scan. Want me to review?"
