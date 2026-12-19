# BlogApp

**Write a post, bookmark it and find it again in the same browser.** BlogApp is a Flutter app for keeping a personal collection of short articles. You can start writing without an account. Saving a post stores it locally in Hive. It stays off the public web, even when you serve the app from a website.

[Web releases](https://github.com/jonasermert/Blog-App/releases) · [Run from source](#run-from-source) · [Report an issue](https://github.com/jonasermert/Blog-App/issues)

| Release baseline | State | Storage | Design |
| --- | --- | --- | --- |
| [1.0.0+1](pubspec.yaml) · Flutter 3.44.1 | Provider and ChangeNotifier | Hive | [Jonas Theme](packages/jonas_theme/lib/jonas_theme.dart) |

## Contents

- [Choose a starting point](#choose-a-starting-point)
- [Run the web release](#run-the-web-release)
- [Write and organize posts](#write-and-organize-posts)
- [Find your data after a restart](#find-your-data-after-a-restart)
- [Run from source](#run-from-source)
- [Architecture](#architecture)
- [From a tap to a saved post](#from-a-tap-to-a-saved-post)
- [Hive storage format](#hive-storage-format)
- [Theme and presentation](#theme-and-presentation)
- [Testing and acceptance](#testing-and-acceptance)
- [Build a web release](#build-a-web-release)
- [Publish on GitHub](#publish-on-github)
- [Troubleshooting](#troubleshooting)
- [Development roadmap](#development-roadmap)
- [Contributing](#contributing)
- [Fonts and attribution](#fonts-and-attribution)

## Choose a starting point

| Goal | Start here | What you need |
| --- | --- | --- |
| Try a packaged build | [Web release](#run-the-web-release) | Browser, ZIP utility and a local HTTP server |
| Check how bookmarks work | [First post](#write-and-organize-posts) | A running copy of BlogApp |
| Recover a missing feed | [Storage checklist](#find-your-data-after-a-restart) | The profile and address you used before |
| Change the Flutter code | [Developer setup](#run-from-source) | Git, Flutter and Chrome |

## Run the web release

Download the web archive and its matching checksum from the same [GitHub release](https://github.com/jonasermert/Blog-App/releases). For [v1.0.0](releases/v1.0.0.md), the two files are `BlogApp-v1.0.0-web.zip` and `BlogApp-v1.0.0-web.zip.sha256`. The source code archives listed by GitHub require a separate build.

### macOS and Linux

Open a terminal in the download directory. Verify the archive before extracting it.

```bash
shasum -a 256 -c BlogApp-v1.0.0-web.zip.sha256
```

Continue only if the result is `OK`. Extract into a fresh directory and serve the directory containing `index.html`.

```bash
unzip BlogApp-v1.0.0-web.zip -d blogapp-web
cd blogapp-web
python3 -m http.server 8080 --bind 127.0.0.1
```

### Windows PowerShell

With Python 3 and its Windows launcher installed, run these commands from the download directory.

```powershell
$archive = 'BlogApp-v1.0.0-web.zip'
$expected = ((Get-Content "$archive.sha256" -Raw) -split '\s+')[0]
$actual = (Get-FileHash $archive -Algorithm SHA256).Hash
if ($actual -ne $expected) { throw 'Checksum mismatch' }
Expand-Archive -Path $archive -DestinationPath blogapp-web
Set-Location blogapp-web
py -3 -m http.server 8080 --bind 127.0.0.1
```

### Open the app

Visit [http://127.0.0.1:8080/](http://127.0.0.1:8080/) and bookmark that exact address. Keep the terminal open while using the app. Press **Ctrl+C** to stop the server. Next time, run just the server command from the extracted directory.

> [!IMPORTANT]
> The ZIP contains the app. Your posts live in the browser profile. Downloading another copy of the ZIP will never restore deleted site data.

## Write and organize posts

The interface is in German. This walkthrough uses the icons and their positions so you can follow it without translating the controls.

1. **Create a post.** Select the plus button on the home screen. Enter a title such as *Weekend in Erfurt* and a few lines of text. Both fields require at least one non-whitespace character.
2. **Save and read.** Save the post and open its card. The feed shows the date and a preview. The detail screen shows the full text and creation time.
3. **Bookmark it.** Tap the bookmark in the detail view. Return home and open the bookmarks icon in the top bar. Your post appears there too.
4. **Remove the bookmark.** Toggle the bookmark in Favorites. The card disappears from that list. Open the home feed to see that the post is still there.
5. **Try the theme switch.** The app starts with the system theme. The switch changes the current session between light and dark.

> [!WARNING]
> The trash icon deletes the underlying post immediately, including when you use it in Favorites. There is no undo. Use the bookmark icon to remove a post from Favorites while keeping the text.

### Screen navigation

```mermaid
flowchart TD
    Home[Home feed] -->|Plus| Form[New post]
    Form -->|Save valid input| Home
    Home -->|Bookmarks| Favorites
    Home -->|Open card| Detail[Post details]
    Favorites -->|Open card| Detail
    Detail -->|Back| Previous[Previous list]
    Detail -->|Delete| Previous
```

### What the current version supports

| Action | Behavior |
| --- | --- |
| Browse | Newest posts appear first. Long previews show the first 140 UTF-16 code units followed by an ellipsis. |
| Read | Cards use `dd.MM.yyyy`. Details include the time in `dd.MM.yyyy HH:mm` format. |
| Organize | Each post has one bookmark flag. A post can appear in both lists without duplicating its content. |
| Revise | There is no edit screen. Copy any text you want to keep before replacing a post. |
| Share or back up | There is no public publishing, account sync or automatic backup. Keep a separate copy of important writing. |

## Find your data after a restart

On the web, the browser separates storage by **origin**. The scheme, host and port all matter. The following examples assume you first saved a post at `http://127.0.0.1:8080/`.

| Where you open BlogApp | Same storage? | Reason |
| --- | --- | --- |
| Same URL in the same regular profile | Yes, if site data remains | Same origin and profile |
| `http://localhost:8080/` | No | Different host |
| `http://127.0.0.1:8081/` | No | Different port |
| `https://127.0.0.1:8080/` | No | Different scheme |
| Same URL in another browser profile | No | Separate profile storage |

If the feed looks empty, first check whether you opened Favorites. Then compare the address bar with your bookmark and check the browser profile. Return to the original address before attempting any cleanup. Clearing site data can permanently erase the collection.

For a web upgrade, unpack the new build into a fresh folder. Stop the old server and serve the new folder on the same address. Keep a copy of important text outside the app before upgrading.

## Run from source

The [release workflow](.github/workflows/release.yml) pins Flutter **3.44.1** on the stable channel. The v1.0.0 development baseline pairs it with Dart **3.12.1**. The app declares Dart `^3.7.0`, but the checked-in [lockfile](pubspec.lock) requires Dart `>=3.10.3 <4.0.0` and Flutter `>=3.38.4`.

```bash
git clone https://github.com/jonasermert/Blog-App.git
cd Blog-App
flutter --version
flutter doctor -v
flutter devices
flutter pub get --enforce-lockfile
flutter run -d chrome --web-port=7357
```

Run the commands from the repository root after cloning. Flutter resolves `jonas_theme` from [packages/jonas_theme](packages/jonas_theme) through a path dependency. Keep that folder alongside the app.

The fixed development port keeps the address predictable. Flutter may launch Chrome with a temporary profile. For a persistence check across separate launches, use the [packaged build](#run-the-web-release) in your usual browser profile.

## Architecture

[main.dart](lib/main.dart) initializes Flutter bindings, awaits Hive initialization and opens the post box before calling `runApp`. The app passes the ready storage service into `BlogProvider`. That ordering lets the provider read the first list synchronously when a widget requests it.

```mermaid
flowchart TD
    Root[BlogApp] -->|Provides| Provider[BlogProvider]
    Root -->|Theme mode| UI[Screens and widgets]
    Theme[Jonas Theme] -->|Light and dark styles| UI
    UI -->|Commands| Provider
    Provider -->|Change notifications| UI
    Provider --> Service[BlogStorageService]
    Service --> Box[(Hive blog_posts)]
    Box --- Adapter[BlogPostAdapter]
```

### Where to change a behavior

| Task | Start with | Follow through to |
| --- | --- | --- |
| Change startup or theme selection | [App root](lib/main.dart) | [Home screen](lib/screens/home_screen.dart) |
| Change required fields | [Post form](lib/screens/add_post_screen.dart) | [Provider](lib/providers/blog_provider.dart) |
| Adjust previews or timestamps | [Post card](lib/widgets/post_card.dart) | [Detail screen](lib/screens/post_detail_screen.dart) |
| Change bookmark behavior | [Favorite button](lib/widgets/favorite_button.dart) | [Favorites screen](lib/screens/favorites_screen.dart) |
| Explain an empty list | [Empty state](lib/widgets/empty_state.dart) | Home and Favorites supply different messages |
| Change sort order | [Storage service](lib/services/blog_storage_service.dart) | [Provider tests](test/blog_provider_test.dart) |
| Add a persisted field | [Model and adapter](lib/models/blog_post.dart) | Read and write compatibility tests |
| Change shared colors | [Color tokens](packages/jonas_theme/lib/ui/tokens/tw_colors.dart) | [Theme exports](packages/jonas_theme/lib/jonas_theme.dart) |
| Adjust the web entry point | [HTML shell](web/index.html) | [Release script](tool/build_web_release.sh) |

### Dependencies by responsibility

| Dependency | Role in BlogApp |
| --- | --- |
| Flutter Material | Routes, forms, lists, scaffold and icon buttons |
| `provider` | Shares a single change notifier across screens |
| `hive_flutter` and `hive` | Initialize storage, open the typed box and serialize posts |
| `uuid` | Generate a version 4 UUID for every new post |
| `intl` | Format dates in cards and detail views |
| [Local theme package](packages/jonas_theme/pubspec.yaml) | Supplies the light and dark themes, component styles and spacing |

## From a tap to a saved post

The form validates both inputs before calling the provider. The provider trims the submitted strings, generates the ID and sets the creation time. The storage service writes the new object under that ID.

```mermaid
sequenceDiagram
    actor Writer
    participant Form as AddPostScreen
    participant State as BlogProvider
    participant Store as BlogStorageService
    participant DB as Hive
    Writer->>Form: Save
    alt Blank title or body
        Form-->>Writer: Show field validation
    else Valid input
        Form->>State: addPost(title, content)
        State->>Store: add(post)
        Store->>DB: put(post.id, post)
        DB-->>Store: Write completed
        Store-->>State: Return
        State->>Store: getAll()
        Store-->>State: Newest first
        State->>State: notifyListeners()
        State-->>Form: Save completed
        Form-->>Writer: Return to feed if mounted
    end
```

### Reading state and issuing commands

The [home screen](lib/screens/home_screen.dart) subscribes to changes during its build.

```dart
final posts = context.watch<BlogProvider>().posts;
```

A button can issue a command without subscribing. This example assumes a widget below the provider and a post ID from the selected card.

```dart
Future<void> toggleBookmark(BuildContext context, String postId) async {
  await context.read<BlogProvider>().toggleFavorite(postId);
}
```

The [provider](lib/providers/blog_provider.dart) derives Favorites from the current list every time the getter runs.

```dart
List<BlogPost> get favorites =>
    _posts.where((post) => post.isFavorite).toList(growable: false);
```

This explains two visible behaviors. Bookmarking an older article preserves its original position by creation date. Deleting a bookmarked article removes it from both lists because both views read the same records.

### Detail view and missing IDs

A card passes its post ID to the detail route. On rebuild, the route looks up the current object using `postById`. A missing ID produces a deleted-post message. Calling `toggleFavorite` with an unknown ID returns early without writing to Hive.

## Hive storage format

The [storage service](lib/services/blog_storage_service.dart) opens `Box<BlogPost>` under the name `blog_posts`. The [handwritten adapter](lib/models/blog_post.dart) uses type ID **1**. Each record starts with the number of fields, followed by numeric field IDs and their values.

| Field ID | Property | Dart type | Meaning |
| --- | --- | --- | --- |
| 0 | `id` | `String` | Stable UUID, also used as the box key |
| 1 | `title` | `String` | Trimmed title |
| 2 | `content` | `String` | Trimmed body, including text beyond the preview |
| 3 | `createdAt` | `DateTime` | Creation time used for ordering |
| 4 | `isFavorite` | `bool` | Defaults to false when missing or null |

### How writes differ

| Command | Hive operation | Result |
| --- | --- | --- |
| `addPost` | `_box.put(post.id, post)` | Inserts a new object |
| `toggleFavorite` | `post.save()` | Updates the stored object in place |
| `deletePost` | `_box.delete(id)` | Removes the record |

After each successful write, the provider reloads the records and notifies listeners. The service sorts a fresh list using the following comparison.

```dart
final posts = _box.values.toList()
  ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
```

For a collection of *n* posts, each refresh copies *n* records and sorts them. Reading Favorites scans the list again. If a large feed becomes slow, measure both operations separately from widget rendering before changing the storage design.

### Evolving the adapter

For example, a future optional summary could use field ID 5. Preserve IDs 0 through 4, increment the written field count from five to six and give old records a fallback when field 5 is absent. Add a test that reads an old record, saves it with the new adapter and reopens the box. Avoid reusing a retired field ID for a different meaning.

## Theme and presentation

Theme selection belongs to the root widget. Post data belongs to the provider. This separation explains why a bookmark survives a restart while a manual theme choice resets to the system preference.

- **Global appearance** comes from `AppTheme.light` and `AppTheme.dark`.
- **Screen spacing** uses shared values such as `context.spacing.lg`.
- **Reusable controls** include `TwCard` for posts and `TwThemeSwitch` in the home app bar.
- **Typography** uses font assets declared in [pubspec.yaml](pubspec.yaml). Keep asset paths and family names consistent when replacing a font.

When changing the theme, check a long title, a multiline body and both empty states in light and dark mode. Verify the bookmark remains recognizable in both states.

## Testing and acceptance

Run the same dependency, analysis and test commands used by the release script.

```bash
flutter pub get --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
```

For a focused check while working on persistence, run the provider suite.

```bash
flutter test --no-pub test/blog_provider_test.dart
```

### Automated coverage

The [provider tests](test/blog_provider_test.dart) initialize Hive in a temporary directory. They can close Hive and construct a fresh service and provider to exercise a restart. Teardown closes the box and removes the temporary directory.

| Scenario | What the test checks |
| --- | --- |
| Save and reopen | Leading and trailing whitespace is removed, Unicode text survives and the bookmark is retained. |
| Delete a favorite | The selected post disappears from Favorites and the other post remains. |
| Write dates out of order | The feed follows creation dates independently of insertion order. |

The tests use the filesystem through `dart:io`. Run them with the default Flutter test runner. Check browser storage separately in the packaged app.

### Manual browser checks

Use a disposable browser profile and sample text. Follow the [web startup instructions](#run-the-web-release) and keep the same origin throughout this checklist.

- [ ] Start with an empty collection. Verify that Home and Favorites give different guidance.
- [ ] Submit a whitespace-only title and then a whitespace-only body. Each invalid submission should keep the form open.
- [ ] Save two posts a few seconds apart. Confirm that the newer one appears first.
- [ ] Use a body longer than 140 characters. Compare the shortened card with the full detail view.
- [ ] Bookmark the older post, reload the page and reopen Favorites. Confirm that only the older post appears there.
- [ ] Remove the bookmark. Verify that both posts still appear on Home.
- [ ] Switch themes and confirm that the text and icons remain readable at a narrow window width.
- [ ] Bookmark the older sample again and delete it from Favorites. Reload and verify that only the newer post remains.

## Build a web release

On macOS or Linux, install Bash, `awk`, `zip`, `unzip` and `shasum` alongside Flutter. Run the [packaging script](tool/build_web_release.sh) from the repository root.

```bash
bash tool/build_web_release.sh
```

The script takes the version before the plus sign in `pubspec.yaml`. For `1.0.0+1`, it produces the following files.

| Path | Purpose |
| --- | --- |
| `build/web/` | Static files ready for a local HTTP server |
| `build/release/BlogApp-v1.0.0-web.zip` | Packaged contents of the web directory |
| `build/release/BlogApp-v1.0.0-web.zip.sha256` | Checksum with the matching archive filename |

### Build and verification steps

1. Read the version and require three numeric components.
2. Resolve the locked dependencies, run static analysis and execute the tests.
3. Build with `flutter build web --release --no-pub --no-web-resources-cdn` to bundle CanvasKit locally.
4. Check that `index.html`, `main.dart.js`, `flutter_bootstrap.js` and `canvaskit/canvaskit.wasm` exist and contain data.
5. Remove any previous archive with the same name and create a fresh ZIP, excluding `.last_build_id`. This prevents obsolete files from surviving an incremental ZIP update.
6. Test the ZIP, generate the checksum and verify it against the archive.

To inspect the final package independently, run these checks from the directory containing both files.

```bash
cd build/release
unzip -tq BlogApp-v1.0.0-web.zip
shasum -a 256 -c BlogApp-v1.0.0-web.zip.sha256
```

A successful checksum confirms that the archive matches the supplied digest. Open the extracted package and complete the [browser checks](#manual-browser-checks) to verify behavior.

## Publish on GitHub

> [!CAUTION]
> The [Web Release workflow](.github/workflows/release.yml) can publish **before a pull request is merged**. Push matching release notes only when the branch is ready to ship. Manual dispatch can also reach the publish job.

### Version agreement

| Input | Example for version 1.0.0 |
| --- | --- |
| Manifest version | `1.0.0+1` |
| Branch | `release/v1.0.0` |
| Non-empty release notes | [releases/v1.0.0.md](releases/v1.0.0.md) |
| GitHub tag | `v1.0.0` |
| Release assets | Web ZIP and matching SHA-256 file |

A push must match **both** the branch pattern `release/v*` and the changed-file pattern `releases/v*.md`. A manual run bypasses the push filters, but the build job still checks the exact branch and notes for the manifest version.

```mermaid
flowchart TD
    Push[Matching branch and notes push] --> Check{Branch and notes valid?}
    Manual[Manual dispatch] --> Check
    Check -->|No| Stop[Stop before packaging]
    Check -->|Yes| Build[Analyze, test and package]
    Build -->|Success| Upload[Upload web-release artifact]
    Upload --> Verify[Download and verify checksum]
    Verify -->|Success| Publish[Create release at tested commit]
```

### Maintainer checklist

- [ ] Choose an unused release version. A build-number-only change produces the same tag.
- [ ] Review the code and run the local release script before pushing release notes.
- [ ] Check the branch name and the release notes filename against the manifest.
- [ ] Inspect the [workflow run](https://github.com/jonasermert/Blog-App/actions/workflows/release.yml). The build job uploads `web-release` with a seven-day retention period.
- [ ] Confirm that the publish job verified the downloaded artifact and that the [release](https://github.com/jonasermert/Blog-App/releases) points to the tested commit.
- [ ] Download both assets and repeat the checksum and browser checks.

The publish job uses `gh release create`. It does not overwrite an existing release. If a run fails late, inspect the existing tag and assets before retrying.

## Troubleshooting

| Symptom | What to check | Next action |
| --- | --- | --- |
| The app opens with an empty feed | Browser profile, host, port and scheme | Return to the [original origin](#find-your-data-after-a-restart). Preserve site data while diagnosing. |
| A post vanished from Favorites | Bookmark state on the home card | Toggle the bookmark again if the post still exists. |
| The save form stays open | Both fields after trimming | Enter visible text in each required field. |
| The theme resets on reload | Current system preference | Select the theme again. Theme choice is session state. |
| The local server reports an occupied port | An earlier server may still be running | Reuse the correct server or stop it before restarting on the same port. |
| The browser lists files or returns 404 | Directory served by the HTTP server | Start the server inside the extracted folder containing `index.html`. |
| The page stays blank | Browser network errors for bootstrap, JavaScript or CanvasKit | Serve the entire extracted directory over HTTP. Check that the asset paths resolve. |
| Locked dependency resolution fails | Flutter and Dart versions, lockfile and local theme directory | Match the [release baseline](#run-from-source) and restore missing tracked files. |
| Chrome is missing from Flutter devices | Output of `flutter doctor -v` and `flutter devices` | Check Chrome installation and Flutter web support. |
| Checksum verification fails | Archive name, version and working directory | Download the matching pair again and verify before extracting. |
| A push starts no release run | Branch and changed paths | Check both push filters. A README-only change does not trigger a release. |
| A manual release stops at validation | Selected ref and notes file | Select the matching release branch and ensure its versioned notes are non-empty. |

## Development roadmap

These are suggested improvements based on the current implementation. They have no assigned release dates.

| Priority | Proposal | Dependency | Acceptance check |
| --- | --- | --- | --- |
| 1 | Confirm destructive actions | Shared delete behavior for cards and details | Cancel keeps the post and bookmark intact in both views. |
| 1 | Export and restore posts | Versioned format and an explicit duplicate-ID policy | A round trip in a fresh profile preserves IDs, text, dates and bookmarks. |
| 2 | Edit existing posts | Reusable form validation and a provider update method | Editing preserves the original creation date and favorite state. |
| 2 | Remember theme selection | Separate preference storage | A restart restores light, dark or system mode independently of posts. |
| 3 | Search titles and bodies | Filtering rules for Home and Favorites | Clearing a query restores the original order and bookmark state. |

## Contributing

Start with the [source map](#where-to-change-a-behavior). Keep a change focused on one behavior and add a regression test when changing storage or provider logic. For UI changes, include the browser, viewport size and screenshots in both themes.

When [reporting a bug](https://github.com/jonasermert/Blog-App/issues), include the version or commit, launch method, reproduction steps and expected result. For storage issues, mention whether the profile or port changed. Use sample posts and omit private text.

[Back to top](#blogapp)

## Fonts and attribution

BlogApp bundles [Inter](https://github.com/google/fonts/tree/main/ofl/inter) and [Roboto](https://github.com/google/fonts/tree/main/ofl/roboto) under the SIL Open Font License 1.1. The repository includes the [Inter license](assets/fonts/Inter-OFL.txt) and [Roboto license](assets/fonts/Roboto-OFL.txt). These licenses cover the fonts.
