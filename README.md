# homebrew-tap

the homebrew tap for saintMeter, a free loudness meter for windows and mac.

## install

```sh
brew install --cask renderdrx-cmd/tap/saintmeter
```

that is the one line. homebrew trusts the cask you name and installs it, and
the next `brew upgrade` keeps it new.

if you prefer the tap first:

```sh
brew tap renderdrx-cmd/tap
brew trust renderdrx-cmd/tap
brew install --cask saintmeter
```

homebrew 6 asks for that trust because this is not an official tap.

on apple silicon the cask takes `saintmeter-<version>-macos-arm64.dmg`, on an
intel mac `saintmeter-<version>-macos-x64.dmg`. the app goes into
`/Applications`.

## remove

```sh
brew uninstall --cask saintmeter
```

that removes the app. add `--zap` to remove the settings in
`~/Library/Application Support/saintmeter` too.

## the warning the first time

the app is signed ad hoc and is not notarized. if macOS says it cannot check
the developer, right click the app and choose *open* the first time. after that
a double click is enough.

## a new version

1. make the release first, so the dmgs exist.
2. take the two sha256 values from the release assets:

   ```sh
   curl -s https://api.github.com/repos/renderdrx-cmd/saintmeter-native/releases/tags/v1.0.1 \
     | python -c "import json,sys; [print(a['name'], a['digest']) for a in json.load(sys.stdin)['assets']]"
   ```

3. set `version` and the two `sha256` values in `Casks/saintmeter.rb`. the url
   takes the version and the chip by itself.
4. `brew style --fix Casks/saintmeter.rb`, then push. the cask workflow audits
   the cask, then installs and removes it on a mac runner.

the files come from <https://github.com/renderdrx-cmd/saintmeter-native/releases>.
