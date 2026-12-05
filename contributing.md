---
title: "Contributing"
nav_order: 5
---

# Contributing

How to write and organize pages in this wiki.

---

## Status labels

Use these labels in the text so everyone can see what is settled.

| Label | Meaning |
| --- | --- |
| **(Canon)** | Stated in the concept paper, the script, or a confirmed team decision |
| **(Proposed)** | A draft to fill a gap. Keep, change, or cut |
| **Open** | Needs a decision |

## Folder layout

```
Camellia/
├── index.md                 Home
├── glossary.md
├── contributing.md
├── verse/                   Shared setting
│   ├── index.md
│   ├── distortions.md
│   └── organizations.md
└── sonderfeld/              One folder per project
    ├── index.md
    ├── story/
    ├── characters/
    └── anomalies/
```

## Naming

- Files use lowercase kebab-case: `the-pale-rider.md`.
- Each folder has an `index.md` as its landing page.
- Link with relative `.md` paths, for example `[text](page-name.md)` within a folder or `[text](../folder/page-name.md)` across folders.

## Front matter

Every page starts with:

```
---
title: "Page Title"
parent: "Parent Page Title"
grand_parent: "Top-Level Title"
nav_order: 1
---
```

A landing page also needs `has_children: true`. The `parent` value must match the parent page's `title` exactly.

## Adding a new project

1. Create a folder next to `sonderfeld/`, for example `newproject/`.
2. Add `index.md` with `has_children: true` and the next free `nav_order`.
3. Add a row to the project table in the home page.
4. Add where it sits in the [Camellia-verse](verse/index.md).

## Writing rules

- **Never use the word "Distortion" in player-facing text.** Keep it in dev sections.
- Keep dev-only lore (true nature, hidden reveals) in clearly labelled sections.
- Write placeholders as **(Proposed)** or **Open**. Never present a guess as canon.

## Previewing locally

```
bundle install
bundle exec jekyll serve
```

Then open the address printed in the terminal.
