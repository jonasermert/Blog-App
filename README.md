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
| Browse | Newest posts appear first. Long previews show the first 140 Dart string units followed by an ellipsis. |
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

## Fonts and attribution

BlogApp bundles [Inter](https://github.com/google/fonts/tree/main/ofl/inter) and [Roboto](https://github.com/google/fonts/tree/main/ofl/roboto) under the SIL Open Font License 1.1. The repository includes the [Inter license](assets/fonts/Inter-OFL.txt) and [Roboto license](assets/fonts/Roboto-OFL.txt). These licenses cover the fonts.
