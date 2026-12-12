# homebrew-tap

the homebrew tap for saintMeter, a free loudness meter for windows and mac.

```sh
brew install --cask saintmeter
```

that installs the dmg for the chip of the mac: `macos-arm64` on apple silicon,
`macos-x64` on an intel mac. the app goes into `/Applications`.

`brew uninstall --cask saintmeter` removes it. add `--zap` to remove the
settings in `~/Library/Application Support/saintmeter` too.

the app is signed ad hoc and is not notarized. if macOS says it cannot check
the developer, right click the app and choose *open* the first time. after that
a double click is enough.

the cask installs the files of the release at
<https://github.com/renderdrx-cmd/saintmeter-native/releases>.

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
   the cask and installs it on a mac runner.
