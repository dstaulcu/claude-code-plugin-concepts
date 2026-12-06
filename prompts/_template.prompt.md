---
title: <short title of the image>
concept: <concept-slug, matches the images/ folder>
status: todo            # todo | done | retired
model: Gemini           # fill in the exact model/app used
generated:              # YYYY-MM-DD
aspect: 16:9
used_in: docs/<doc>.md
---

# <short title of the image>

## Purpose
One sentence: what should a viewer understand from this picture?

## Prompt
```text
<paste the exact prompt sent to Gemini>

No logos or brand marks anywhere. No text other than what is quoted above.
```

## Must contain (check after generating)
- [ ] exactly N items, each once (number them in the prompt)
- [ ] every quoted word spelled exactly, no stray punctuation
- [ ] no logos or brand marks, no extra text
- [ ] aspect ratio matches the other diagrams
- [ ] element 1

## Iterations
- v1 (YYYY-MM-DD): what was generated, what was wrong, what the next prompt changed.

## Alt text
<one sentence describing the finished image for the Markdown alt text>
