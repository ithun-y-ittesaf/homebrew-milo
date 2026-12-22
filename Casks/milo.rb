cask "milo" do
  version "0.3.0"
  sha256 "6c5273134c760429d1ca842a5140cba47459a3b01ffbeba1a172089763ab16b0"

  url "https://github.com/ithun-y-ittesaf/milo/releases/download/v#{version}/Milo_#{version}_universal.dmg"
  name "Milo"
  desc "Markdown and LaTeX note-taking editor"
  homepage "https://github.com/ithun-y-ittesaf/milo"

  app "Milo.app"

  # Milo is not notarized by Apple yet, so macOS would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Milo.app"]
  end

  zap trash: [
    "~/Library/Caches/org.milo-editor.milo",
    "~/Library/Saved Application State/org.milo-editor.milo.savedState",
    "~/Library/WebKit/org.milo-editor.milo",
  ]
end
