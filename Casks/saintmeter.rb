cask "saintmeter" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "dad644ec469efe3aef174bf0162823e9d6f038fc1dbfd71b0a9c67141e055c5e",
         intel: "e4d6a25b9bf782b68afba6f89dccf02c2910b83cc1816e03a9c2adc777fd5a46"

  url "https://github.com/renderdrx-cmd/saintmeter-native/releases/download/v#{version}/saintmeter-#{version}-macos-#{arch}.dmg",
      verified: "github.com/renderdrx-cmd/saintmeter-native/"
  name "saintMeter"
  desc "Loudness meter for LUFS, true peak and loudness range"
  homepage "https://saintmeter.freebuff.site/"

  depends_on macos: ">= :big_sur"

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
