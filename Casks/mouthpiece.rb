cask "mouthpiece" do
  on_arm do
    version "2.2.6"
    sha256 "5fb42ec467898093c63b457a9fe4a8a544c72e8d8845297694420a78d139db88"

    url "https://github.com/NotWizard/Mouthpiece/releases/download/v#{version}/Mouthpiece-#{version}-arm64.dmg"
  end

  on_intel do
    version "2.2.6"
    sha256 "506c5657fd4370f245f859cfe1f4c108241e70802b0c1737af0a89b9d0f9b5d2"

    url "https://github.com/NotWizard/Mouthpiece/releases/download/v#{version}/Mouthpiece-#{version}-x64.dmg"
  end

  name "Mouthpiece"
  desc "Native speech-to-text dictation app"
  homepage "https://github.com/NotWizard/Mouthpiece"

  auto_updates true
  depends_on macos: :sequoia

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Mouthpiece.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mouthpiece.app"],
                   sudo: false
  end

  # `brew upgrade --cask` replaces the .app on disk but cannot swap the
  # already-loaded process — without this stanza users still see the old
  # version until they manually quit and relaunch. `quit:` sends a macOS quit
  # signal to the running app before the upgrade replaces its bundle, so the
  # next launch picks up the new version cleanly.
  uninstall quit: "com.mouthpiece.app"

  zap trash: [
    "~/.cache/mouthpiece",
    "~/Library/Application Support/Mouthpiece",
    "~/Library/Preferences/com.mouthpiece.app.plist",
  ]
end
