<div align="center">

# Skyscribe

AI-powered flight search — filter or chat to find trips, bookmark flights locally, manage saved trips on the dashboard.

![Flutter](https://img.shields.io/badge/Flutter-3.35+-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11+-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/Riverpod-3.3-00ACC1?style=for-the-badge)
![OpenAI](https://img.shields.io/badge/OpenAI-API-412991?style=for-the-badge&logo=openai&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-sqflite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)

</div>

---

## About

Skyscribe uses OpenAI with web search to find commercial flights. Users can search through a filter form or a streaming chat assistant, then save flights to SQLite bookmarks on the dashboard.

## Run

**Prerequisites:** Flutter `>=3.35.0`, Dart `^3.11.5`, OpenAI API key

```bash
flutter pub get
```

Create `.env` in the project root:

```env
OPENAI_API_KEY=sk-...
OPENAI_MODEL=gpt-4o-mini
```

```bash
dart run build_runner build
flutter run
```

## Tech stack

| Layer       | Tools                                                         |
| ----------- | ------------------------------------------------------------- |
| **UI**      | Flutter, Material 3, Google Fonts, Lucide Icons, Skeletonizer |
| **State**   | Riverpod, riverpod_generator                                  |
| **Models**  | Freezed, json_serializable                                    |
| **Network** | openai_dart (Responses API + web search)                      |
| **Storage** | sqflite (bookmarks)                                           |
| **Config**  | flutter_dotenv                                                |

## Project structure

```
lib/
├── core/
│   ├── constant/          # App sizes, layout tokens
│   ├── enums/             # Cabin class, flight status, etc.
│   ├── network/
│   │   ├── dtos/          # Request/response DTOs (Freezed)
│   │   └── services/      # OpenAI flight search & chat services
│   ├── theme/             # AppColors, ThemeSelector, gradients
│   └── utilities/         # Chat config, handlers, stream events, state
├── data/
│   └── local/             # SQLite bookmarks database
├── domain/
│   ├── entities/          # Flight, Bookmark, ChatMessage, …
│   ├── extensions/        # GPT mappers, filters
│   └── providers/         # Riverpod notifiers (search, chat, bookmarks)
└── features/
    ├── screens/dashboard/ # Dashboard, search & chat subscreens
    └── shared/            # Navigation, snackbar
```

## Features

| Screen         | Description                                                         |
| -------------- | ------------------------------------------------------------------- |
| **Dashboard**  | Bookmarked flights, pull-to-refresh, skeleton loading               |
| **Search**     | Route/date/price filters → OpenAI results with load more            |
| **Chat** (FAB) | Natural-language search, streaming AI replies, bookmark by flight # |

---
