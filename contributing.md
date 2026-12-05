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
│   ├── organizations.md
│   ├── locations.md
│   └── characters/          Characters that belong to the verse
│       ├── index.md
│       ├── hanna-fischer.md
│       └── yu-perennia.md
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

## Where characters go

- **Verse characters** (those who appear across projects, or who belong to the setting itself) live in `verse/characters/`.
- **Project characters** (a project's supporting cast) live in that project's own `characters/` folder.
- Every character page starts with an infobox table and uses the same section order. See [Verse Characters](verse/characters/index.md).

## Images

- Put images in `assets/images/`. Character art goes in `assets/images/characters/<character-name>/`.
- Reference them with the `relative_url` filter so they work under the `/camellia-wiki` base path:

{% raw %}
```
<img src="{{ '/assets/images/example.png' | relative_url }}" alt="Describe the image" width="220">
```
{% endraw %}

- Always write alt text.
- Only add images you have the right to publish. The repo and site are public, so check the license of any stock or fan art before uploading it.

## Writing rules

- **Never use the word "Distortion" in player-facing text.** Keep it in dev sections.
- Keep dev-only lore (true nature, hidden reveals) in clearly labelled sections.
- Write placeholders as **(Proposed)** or **Open**. Never present a guess as canon.

## Writing in the CMS

Open `/admin/` on the site (see `README.md` for sign-in). Pages are grouped to match the folders above.

- **Parent** and **Grand parent** must match the parent page's title exactly, or the page will not appear in the sidebar.
- Tick **Has children** only on landing pages (`index.md`).
- New pages need a **Nav order**. Check the neighbouring pages for the next free number.
- For tables and Liquid snippets, use the **Markdown** editor tab rather than rich text, so nothing gets reformatted.
- Each save is a commit to `main`.

## Previewing locally

```
bundle install
bundle exec jekyll serve
```

Then open the address printed in the terminal.
