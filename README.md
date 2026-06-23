# nebari-docs-hugo

A professional, reusable **Hugo documentation theme** styled with the
[Nebari design system](https://github.com/nebari-dev/nebari-design).

It is a thin layer over [Hextra](https://github.com/imfing/hextra) — you get
Hextra's docs UX (full-text search, dark mode, responsive nav, TOC, syntax
highlighting) recolored and typeset with Nebari's brand: magenta primary,
Geist + IBM Plex Mono fonts, Nebari logo, and Nebari motion/radius tokens.

Distributed as a **Hugo Module**, so any number of docs sites can share one
centrally-maintained theme.

## Use it in a docs site (3 steps)

```bash
# 1. New site + module
hugo new site mydocs && cd mydocs
hugo mod init github.com/<you>/mydocs

# 2. Import this theme
cat >> hugo.toml <<'EOF'
[module]
  [[module.imports]]
    path = "github.com/nebari-dev/nebari-docs-hugo"
EOF
hugo mod get github.com/nebari-dev/nebari-docs-hugo

# 3. Add content and run
hugo server
```

Set `baseURL` and `title` in `hugo.toml`. Nebari branding is inherited
automatically. Everything Hextra documents
(<https://imfing.github.io/hextra/docs/>) works unchanged.

### Local development against an unpublished theme

Point the import at a local checkout with a `replace` directive in `go.mod`:

```
replace github.com/nebari-dev/nebari-docs-hugo => ../nebari-docs-hugo
```

## Customizing per site

- **Logo** — override `params.navbar.logo.path` / `.dark` to use your own mark.
- **Colors** — the Nebari magenta drives Hextra's primary ramp via
  `--primary-hue/saturation/lightness`. Override in your site's
  `assets/css/custom.css` to shift brand hue.
- **Anything else** — drop a same-path file in your site to override a theme or
  Hextra file (Hugo union filesystem; site wins).

## How the theming works

| Layer | File | Role |
|-------|------|------|
| Tokens | `assets/css/nebari/tokens.css` | Nebari OKLCH colors as `--nb-*` vars (mirror of the design system) |
| Fonts | `assets/css/nebari/fonts.css` | `@font-face` for self-hosted Geist + IBM Plex Mono (`static/fonts/`) |
| Bridge | `assets/css/nebari/bridge.css` | Maps Hextra's variables onto Nebari (primary ramp, fonts, surfaces, radius, motion) |
| Inject | `layouts/_partials/custom/head-end.html` | Concatenates the above and links it last so it wins the cascade |

Keep the token mirror current with the design system using
`scripts/sync-tokens.sh`.

## Requirements

- Hugo **extended** ≥ 0.146
- Go (for Hugo Modules)

## License

Apache-2.0. Built on Hextra (MIT) and the Nebari design system (Apache-2.0).
