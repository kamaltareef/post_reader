# Lab answers

## Use of AI

I used Claude to generate the model, the API service, the UI screens and the Ask AI screen
with the Gemini API, and to automate the screenshots. I had to fix a deprecated import
(`flutter/material.dart` → `material_ui`), the template's broken widget test, and a runtime
error where `setState(() => _future = ...)` returned a Future. The same bug is also in the
lab's `_refresh` code.

## Check your understanding

### 1. Why does `fetchPosts()` return `Future<List<Post>>` and not `List<Post>`?

The data comes over the network, which takes time. A `Future` is a promise of a value that
arrives later. The function returns the promise at once, so the UI keeps running instead of
freezing. When the data arrives, `FutureBuilder` rebuilds the screen.

### 2. What would happen if you called `fetchPosts()` inside `build()`?

`build()` runs often: after every `setState`, on rotation and on hot reload. Each run would
send a new request and create a new Future, so `FutureBuilder` would go back to the loading
state every time. The result is wasted traffic, flicker, and possibly an endless loading loop.
That is why the request starts once in `initState` and the Future is stored in `_postsFuture`.

### 3. What does `jsonDecode` return for `/posts`, and why do we need `Post.fromJson`?

It returns a `List<dynamic>` whose items are `Map<String, dynamic>`. Maps are untyped:
a typo such as `post['titel']` only shows up at run time as `null`. `Post.fromJson` turns each
map into a typed `Post` object, so the compiler catches a mistake such as `post.titel`
before the app runs.

### 4. Which three states must `FutureBuilder` handle?

- **Waiting** (`ConnectionState.waiting`): a spinner.
- **Error** (`snapshot.hasError`): an error message and a Retry button.
- **Data** (`snapshot.data`): the list of posts.

The order matters: check waiting first, then error, and only then use `snapshot.data!`.

### 5. GET succeeded with 200, POST with 201. What is the difference?

**200 OK** means the request succeeded. Here the server returned the data we asked for.
**201 Created** means the request succeeded **and a new resource was created** on the server.
The server returns the new resource, which is why we got the post back with `id: 101`.

### 6. Why is it unsafe to put an AI API key inside the app's code?

Anyone who installs the app can extract the key from it. On the web it is even easier: the
key is visible in the browser's developer tools. If the code is in Git, the key also stays in
the repository's history. Whoever has the key can use it on your account and run up charges.
`--dart-define` keeps the key out of the source code, but it is still built into the app.
The real solution is a backend: only the server holds the key, and the app calls the server
instead of the AI provider directly.
