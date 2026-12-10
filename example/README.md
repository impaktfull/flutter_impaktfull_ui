# impaktfull_ui example

The live demo of [impaktfull_ui](https://pub.dev/packages/impaktfull_ui), deployed to GitHub Pages. Everything in it is built with the components of the package.

| Section | Route | What it shows |
|---|---|---|
| Demos | `/`, `/demos/<slug>` | Four made-up products: Brewline (subscription commerce), Fernbank (banking), Tandem (project management) and Harbor & Pine (travel booking) |
| Catalog | `/catalog`, `/catalog/<slug>` | Every component, searchable, with a playground, its variants and the code |
| Theme builder | `/theme-builder` | Pick an accent, a base theme, a radius, a font and light or dark, and copy the shortest code for that theme |

The theme builder keeps its choices in the URL (`/theme-builder?accent=0ea5e9&radius=16`), so a theme can be shared with a link.

## Run

```bash
flutter run -d chrome
flutter test
```
