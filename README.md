# Laudate
A set of essential Catholic prayers in Latin, of course.

## Build Instructions
1. `pipenv install`: Install the latex-rubber build system
2. `pipenv shell`: Drop into the local project python/pip environment
3. `make all`: Build all pdf documents

## Icon Dimensions
Crop all icons using fixed aspect ratio: `50.8mm:76.2mm`.

## Typst: Accents and Ligatures
The Typst cards (`make typst`) are written in plain UTF-8, so accents and
ligatures are typed as the characters themselves, not as TeX macros.

| TeX                                 | Typst         | Notes                     |
|-------------------------------------|---------------|---------------------------|
| `\'a` `\'e` `\'i` `\'o` `\'u` `\'y` | `á é í ó ú ý` | acute (stress) marks      |
| `\'A` `\'I`                         | `Á Í`         | accented capitals         |
| `` \`a `` `` \`e ``                 | `à è`         | grave marks               |
| `\ae` `\AE`                         | `æ Æ`         | e.g. `nostræ`, `Divinæ`   |
| `\oe` `\OE`                         | `œ Œ`         | e.g. `cœlum`              |
| `\'\ae`                             | `ǽ`           | accented æ (U+01FD)       |

If a character is hard to type, use a Unicode escape in markup, e.g.
`\u{e1}` (á), `\u{e0}` (à), `\u{e6}` (æ), `\u{153}` (œ), `\u{1fd}` (ǽ). A
bare letter followed by a combining mark also works and renders identically
in the body font: `a\u{301}` (acute), `a\u{300}` (grave).

Typographic ligatures (fi, fl, ff, ffi) are applied automatically by the
body font, Libertinus Serif. Turn them off locally with
`#text(ligatures: false)[...]`. Libertinus has no historical ligatures
(ct, st), so `discretionary-ligatures: true` has no effect. Note that æ and
œ are letters, not automatic ligatures: always type them explicitly.

### Drop Caps
The Goudy Initialen font only contains the plain capitals A–Z: no
accented capitals, Æ or Œ, and no lowercase. Pass an unaccented letter to
`#lettrine` and keep any accents in the rest of the word, e.g.
`#lettrine[A][ve María]`. A character missing from Goudy Initialen falls
back to a plain Libertinus capital, which will look out of place beside the
other cards. Accents and ligatures in the text beside or after the drop cap
are set in the body font and work normally.

## TeX Package Dependencies
```bash
tlmgr install collection-latex cfr-initials erewhon etoolbox \
              initials lettrine marvosym mdframed minifp \
              needspace pgf subfiles verse xcolor xkeyval \
              xstring zref
```
