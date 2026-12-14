# Documentation

## Project Version

We are working on version 2.2.1. All changelog entries go under the `2.2.1` heading unless explicitly told otherwise.

## README Style

When writing or editing the README, follow this style:

- Start with a single H1 title followed by a one-line description. No badges, no banners.
- Use H2 sections for major topics. No H3 or deeper nesting.
- Keep sections short and scannable. Prefer bullet lists over paragraphs.
- Config entries use inline code for the key name, an em dash, then a brief description with default value in parentheses.
- Group config entries under bold sub-labels (e.g. **Toggles:**, **Limits:**, **Exclusions:**).
- Gameplay behavior sections describe mechanics in plain bullet points. No step-by-step tutorials.
- Lua interface section lists function signatures as inline code with a brief description after an em dash.
- Changelog is a fenced code block with version heading and bullet points.
- Changelog entries are written from the user's standpoint. No technical details, no internal function names, no implementation specifics.
- Installation section is allowed (brief, no badges, no screenshots).
- No requirements section beyond what's in Installation. No badges, no screenshots.
- No "Table of Contents" section.
- End with short Compatibility and Permissions sections.
- Tone: direct, concise, informative. No marketing language.

## README Updates

When asked to update the README, do NOT rewrite existing text with different wording. Instead:

- Analyze what is missing from the README compared to the current code.
- Analyze what has changed in the code that makes existing README content incorrect.
- Only add missing information or correct factual inaccuracies (wrong paths, wrong defaults, missing features).
- Preserve the original phrasing of everything that is still accurate.
