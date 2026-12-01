# Typst Copy-Paste Snippets

Use this on top to get started with a new typst file:
```typst
#import "../template.typ": *
#show: project.with(
  title: "title",
  authors: ("Katharina Tschirky"),
  lang: "de", //optional, default is en
  region: "CH", //optional, default is us
)
```

The template adds title pages, headers/footers, table styling, localized labels,
and an automatic glossary. Mark terms in the text with:

```typst
#glossary-term("Begriff")
```

Then print the glossary at the end:

```typst
#glossary()
```

This line is an example for adding a centered image:

```typst
#align(center, image("img/wrstat_07.png", width: 50%))
```

The final `\` inserts a line break in Typst and can be used as a quick spacing
helper after the template setup.

The following grid can be used to place contents next to each other:
```typst
#grid(
  columns: (auto, auto),
  gutter: 2em,
  [
    asdf
  ],
  [
    blabla
  ],
)

```

## Callout Blocks

Use callout blocks for important notes, definitions, examples, warnings, and
formulas.

```typst
#tip[
  Merke: This is an important takeaway.
]

#definition[
  A short definition or key concept.
]

#example[
  A short example or sample case.
]

#warning[
  Achtung: Something that is easy to miss.
]

#formula[
  Important formula or calculation rule.
]
```

For a custom block title or accent, use `#callout`:

```typst
#callout(title: "Exam Tip")[
  Read the question carefully before choosing the legal basis.
]
```

## Cheatsheet Template

Use `template-cheatsheet.typ` for compact reference sheets. The following setup
assumes your file is inside a course folder, such as `NiSec/cheatsheet.typ`:

```typst
#import "../template-cheatsheet.typ": *
#show: cheatsheet.with(title: "NiSec", orientation: "landscape")

= Introduction
Normal text and *important terms*.

= Key concepts
- First point
- Second point
```

For a file in the repository root, import `"template-cheatsheet.typ"` instead.
The import exposes the helpers; the `#show` line applies the layout and styles.
The `title` sets PDF metadata and does not print a title on the page.

### Layout Options

The default layout uses A4 landscape, six columns, 5 mm page margins, a 5 pt
column gutter, and Calibri at 5 pt. The column count is fixed in the template.

These are the parameters and defaults declared by `cheatsheet`:

| Parameter | Default | Purpose |
| --- | --- | --- |
| `title` | `none` | Optional PDF document title |
| `gutter` | `5pt` | Space between columns |
| `margin` | `5mm` | Page margins |
| `orientation` | `"landscape"` | Use `"landscape"` or `"portrait"` |
| `lang` | `"en"` | Text language |
| `region` | `"US"` | Text region |
| `body` | Required positional content | Supplied automatically by `#show` |

For example, this setup explicitly uses the default layout and language:

```typst
#show: cheatsheet.with(
  title: "Course",
  gutter: 5pt,
  margin: 5mm,
  orientation: "landscape",
  lang: "en",
  region: "US",
)
```

You can omit any named option to keep its default, or override it for this file
(for example, `margin: 6mm` or `lang: "de", region: "CH"`). Do not pass `body`
to `.with(...)`: the show rule passes the document content to it automatically.
Font size and column count are not parameters of `cheatsheet`; the font override
below is a separate show rule.

Use one `#show: cheatsheet.with(...)` setup per file. Portrait orientation still
uses six columns, so each column becomes narrower.

### Font Sizes for One File

To use 6 pt normal text and scale the other text styles proportionally, put this
after the `#show: cheatsheet.with(...)` line and before your content:

```typst
// Scale the template's 5pt body text to 6pt.
#show text: it => context {
  set text(size: text.size * 1.2)
  it
}
```

This override applies only to the current document. For another body size, use
the desired size divided by 5 pt as the multiplier (for example, `1.4` for 7 pt).
It also scales explicit text sizes in your content. Fixed page margins, column
gutters, borders, and padding retain their original sizes.

| Text style | Default | With 6 pt body text |
| --- | --- | --- |
| Normal text and table headers | 5 pt | 6 pt |
| Section headings | 7 pt | 8.4 pt |
| Strong text, subheadings, keywords | 6 pt | 7.2 pt |
| Captions and `tiny` text | 4.5 pt | 5.4 pt |
| Raw text / code | 4.8 pt | 5.76 pt |

### Sections and Emphasis

Level-one headings (`=`) use the colored section style. Subheadings (`==`,
`===`, and deeper) use plain bold text at 6 pt, without a colored background or
border. Use heading syntax for document sections; the `subhead` helper remains
available for inline use and box titles. Use `keyword` for a bold term with an
optional explanation:

```typst
= Cryptography

== Symmetric encryption
Both parties share a secret key.

#keyword("AES", body: [A symmetric block cipher.])
#keyword("Confidentiality")

#tiny[Small supporting detail.]

#section("Custom section", fill: cheat_teal_light, body: [
  Content directly below the colored heading.
])
```

### Boxes and Notes

```typst
#box(title: "Definition")[
  A short definition with a border.
]

#note(title: "Remember")[
  A note with a light gray background.
]

#box(title: "Custom", fill: cheat_pink, stroke: 0.5pt + cheat_teal)[
  Custom colors and border.
]
```

Both helpers accept an optional `title`. `box` also accepts `fill` and `stroke`;
`note` uses the template's light gray fill.

### Tables

The first row receives a teal background and bold white text. Use a regular
Typst `#table` to supply multiple cells:

```typst
#table(
  columns: (1fr, 2fr),
  [Term], [Meaning],
  [AES], [Symmetric encryption],
  [RSA], [Asymmetric cryptography],
)
```

The template also exports `cheat-table(columns: auto, header-fill: cheat_teal,
body)`. Its current implementation accepts a single body argument rather than
multiple cell arguments; use `table` for multi-cell examples like the one above.

### Images and Column Breaks

Image paths are relative to the file containing the call. Percent widths refer
to the available column width.

```typst
#image-block("img/diagram.png", width: 100%, caption: [Protocol overview])

#divider()

// Continue at the top of the next column.
#break-column()
```

Omit `caption` for an image without a caption. Content flows automatically
between columns; use explicit breaks only where you need them.

### Template Colors

The imported colors are `cheat_pink` (`#efc4e6`), `cheat_teal` (`#176b86`),
`cheat_teal_light` (`#2f9bc2`), `cheat_line` (black), and `cheat_soft` (`#f5f5f5`).
Use them in helpers or supply your own `rgb(...)` color.
