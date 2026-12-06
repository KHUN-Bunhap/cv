# CV — Khun Bunhap

A responsive, single-page CV built with Flutter for the web.

## Structure

| File | Purpose |
| --- | --- |
| `lib/cv_data.dart` | All CV content: contact details, summary, experience, education, skills |
| `lib/cv_theme.dart` | Colour palette and type scale |
| `lib/cv_page.dart` | Responsive layout (sidebar + main column on desktop, stacked on mobile) |
| `lib/main.dart` | App entry point and theme setup |

To update the CV, edit `lib/cv_data.dart` — the layout adapts automatically.

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

## Build for web

```bash
flutter build web --release --base-href /cv/
```

The output is written to `build/web`. To print or save as PDF, open the page in a
browser and use the browser's print dialog.
