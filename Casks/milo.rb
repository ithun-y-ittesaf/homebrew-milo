cask "milo" do
  version "0.2.0"
  sha256 "795e09f015812dedd0bba96fdfb0a1dcbe6678767264465a24243fe69100a931"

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
