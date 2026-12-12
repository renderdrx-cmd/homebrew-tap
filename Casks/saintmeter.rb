cask "saintmeter" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "0c44518a2009f753ebd7b56c31c7e3f4c5e451e819f27826eefc8c7c71f03159",
         intel: "04c3487cf9251105cc3885edf7aebffef40057c578e05eaf651ec87c37623de6"

  url "https://github.com/renderdrx-cmd/saintmeter-native/releases/download/v#{version}/saintmeter-#{version}-macos-#{arch}.dmg",
      verified: "github.com/renderdrx-cmd/saintmeter-native/"
  name "saintMeter"
  desc "Loudness meter for LUFS, true peak and loudness range"
  homepage "https://saintmarzi-repos.freebuff.site/saintmeter/"

  depends_on :macos

  app "saintmeter.app"

  zap trash: "~/Library/Application Support/saintmeter"

  caveats <<~EOS
    saintMeter is signed ad hoc and is not notarized. If macOS says it cannot
    check the developer, right click the app and choose Open the first time.
    After that a double click is enough.

    The settings live in ~/Library/Application Support/saintmeter. A plain
    uninstall keeps them; add --zap to remove them too.
  EOS
end
