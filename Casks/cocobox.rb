cask "cocobox" do
  version "0.16.0"
  sha256 "7038b973d0cb7fde1e923fc1b2cdec2f04722f63e96029b682e5c97d070ad40f"

  url "https://releases.cocobox.io/darwin-aarch64/Cocobox_#{version}_aarch64.dmg"
  name "Cocobox"
  desc "Run AI coding agents side by side, each on its own branch"
  homepage "https://cocobox.io/"

  livecheck do
    url "https://releases.cocobox.io/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Cocobox.app"

  # ~/.local/share/cocobox is left out on purpose: it holds the agents' git worktrees,
  # which can contain uncommitted work.
  zap trash: [
    "~/.config/cocobox",
    "~/Library/Caches/cocobox-desktop",
    "~/Library/Caches/io.cocobox.desktop",
    "~/Library/Preferences/cocobox-desktop.plist",
    "~/Library/Preferences/io.cocobox.desktop.plist",
    "~/Library/Saved Application State/io.cocobox.desktop.savedState",
    "~/Library/WebKit/cocobox-desktop",
    "~/Library/WebKit/cocobox-office",
    "~/Library/WebKit/io.cocobox.desktop",
  ]
end
