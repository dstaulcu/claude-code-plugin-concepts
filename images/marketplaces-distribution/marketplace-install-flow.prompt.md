---
title: Marketplace to installed plugin flow
concept: marketplaces-distribution
status: todo
model: Gemini
generated:
aspect: 16:9
used_in: docs/02-marketplaces-distribution.md
---

# Marketplace to installed plugin flow

## Purpose
Show the path from a plugin repo, to a marketplace catalog, to a plugin enabled in a user's session.

## Prompt
```text
Create a clean, modern left-to-right flow diagram on a warm off-white background with flat vector icons and clean sans-serif text. Four rounded cards joined by arrows: 1 "Plugin repo" (folder icon, caption "my-plugin"); 2 "Marketplace" (storefront icon, caption ".claude-plugin/marketplace.json lists plugins"); 3 "/plugin marketplace add" then "/plugin install my-plugin@team-tools" (terminal icon); 4 "Installed and enabled" (check icon, caption "cached locally, scope: user / project / local"). A small shield note under card 2: "Review before listing". No extra text.
```

## Must contain
- [ ] Four steps in order, arrows left to right
- [ ] Both slash commands spelled exactly as above

## Iterations
- (none yet)

## Alt text
Flow from a plugin repository to a marketplace catalog, to the install commands, to an enabled plugin.
