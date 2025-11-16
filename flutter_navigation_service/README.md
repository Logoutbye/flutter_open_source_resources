# flutter_navigation_service

A tiny, reusable navigation helper for Flutter apps built on top of the default `Navigator` API.

No `go_router`, no huge route tables, no over-engineering — just a simple `navigatorKey`, a small service class, and a custom slide transition you can drop into any project.

---

## Why?

Most small–medium apps don’t need a full routing framework.

I wanted:

- A **global** `navigatorKey` so I can navigate without passing `BuildContext` everywhere
- Simple helpers: `push`, `pushReplacement`, `pushAndRemoveAll`, etc.
- Clean **slide transitions** (left, right, top, bottom)
- The ability to still use **named routes** and pass models/arguments when needed
- Something I can just copy into any new app and go

So this repo is literally that: a minimal pattern, not a “routing framework”.

---

## Files

- `lib/my_navigation_service.dart`  
  Global navigation service wrapping `NavigatorState`:
  - `push`, `pushReplacement`
  - `pushNamed`, `pushReplacementNamed`
  - `pushAndRemoveAll`, `pushAndRemoveUntil`
  - `pushWithCustomTransition`, `pushReplacementWithCustomTransition`
  - `pop`, `popUntilNamed`, `popUntilRoot`

- `lib/slide_transition_page.dart`  
  A `PageRouteBuilder` that adds configurable slide transitions:
  - Supports `SlideDirection.left`, `right`, `top`, `bottom`
  - Uses `Curves.easeOut` / `Curves.easeIn` for smooth animations
  - Can be reused for any screen

---

## How to use

### 1. Add the files

Copy these two files into your project, for example:

```text
lib/
  configs/
    navigation/
      my_navigation_service.dart
      slide_transition_page.dart
