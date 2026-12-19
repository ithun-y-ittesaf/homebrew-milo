cask "milo" do
  version "0.1.2"
  sha256 "3ce06f29ef221d0162f6324e84afa083a78b6846a8e2d43a9e472b5e3fb81929"

  url "https://github.com/ithun-y-ittesaf/milo/releases/download/v#{version}/Milo_#{version}_universal.dmg"
  name "Milo"
  desc "Markdown and LaTeX note-taking editor"
  homepage "https://github.com/ithun-y-ittesaf/milo"

  livecheck do
    url :url
    strategy :github_releases
  end

  app "Milo.app"

  # Milo is not notarized by Apple yet, so macOS would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Milo.app"]
  end

  zap trash: [
    "~/Library/Caches/org.milo-editor.milo",
    "~/Library/Saved Application State/org.milo-editor.milo.savedState",
    "~/Library/WebKit/org.milo-editor.milo",
  ]
end
