# Hotbar for Homebrew

This tap installs [Hotbar](https://gethotbar.app/), a Dock shelf of app icons that flips between pages as you scroll.

```sh
brew install --cask gethotbar/tap/hotbar
```

Hotbar needs macOS 26 or later on Apple silicon.

Installing by the full name `gethotbar/tap/hotbar` also tells Homebrew to trust this one cask. Commands such as `brew info gethotbar/tap/hotbar` refuse to load it before that, so run `brew trust --cask gethotbar/tap/hotbar` first if you want to look before installing.

## Updates

Hotbar updates itself. Automatic checks stay off until you turn them on in **Settings › General**, and you can also check from the app menu. Because the app updates itself, `brew upgrade` skips it unless you pass `--greedy`.

## Uninstall

```sh
brew uninstall --cask hotbar
```

To also remove your pages, settings and update caches, add `--zap`. This deletes:

- `~/Library/Application Support/Hotbar`
- `~/Library/Caches/app.hotbar.Hotbar`
- `~/Library/HTTPStorages/app.hotbar.Hotbar`
- `~/Library/Preferences/app.hotbar.Hotbar.plist`
- `~/Library/Saved Application State/app.hotbar.Hotbar.savedState`

## Maintainers: after each release

The release workflow publishes `https://updates.gethotbar.app/Hotbar-<version>.dmg` and attaches `SHA256SUMS` to the GitHub release `v<version>`. Once both are live, run this from the tap's root:

```sh
bash script/bump-cask 1.0
brew style --cask Casks/hotbar.rb
brew audit --cask --strict --online gethotbar/tap/hotbar
```

The script fails, and leaves the cask unchanged, unless all of these hold:

- the live appcast offers the version
- the DMG on the update host matches the release's `SHA256SUMS`
- the cask has exactly one `version` line and one `sha256` line

It then rewrites only those two lines and doesn't commit. Commit the change to `main` yourself.

Every pull request, and any manual run of **Test the cask**, installs the cask on macOS 26 with the command above, audits it, checks the app's signature, notarization and version, then uninstalls it with `--zap` and checks that nothing is left.
