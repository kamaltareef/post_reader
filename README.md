# Post Reader

Flutter API lab: fetches posts from [JSONPlaceholder](https://jsonplaceholder.typicode.com),
shows them in a list (loading / error / data states), sends a new post with POST,
and has an **Ask AI** screen that calls the Gemini API.

## Run

```bash
flutter pub get
flutter run -d chrome --dart-define=AI_API_KEY=your_key_here
```

The API key is passed at run time and is never stored in the code.
Optional: `--dart-define=AI_MODEL=<model name>` (default `gemini-3.8-flash`).

## Files

- `lib/post.dart`: `Post` model with `fromJson` / `toJson`
- `lib/api_service.dart`: `fetchPosts()` (GET) and `createPost()` (POST)
- `lib/main.dart`: post list screen with `FutureBuilder`, pull-to-refresh, Retry, send button
- `lib/ai_service.dart`, `lib/ask_ai_screen.dart`: Ask AI challenge

## Answers

See [ANSWERS.md](ANSWERS.md) for the use of AI and the "check your understanding" questions.

## Screenshots

| Loading | Post list | Created post | AI answer | Error |
|---|---|---|---|---|
| ![](screenshots/1_loading_spinner.png) | ![](screenshots/2_post_list.png) | ![](screenshots/3_created_post.png) | ![](screenshots/4_ai_answer.webp) | ![](screenshots/5_error_retry.png) |
