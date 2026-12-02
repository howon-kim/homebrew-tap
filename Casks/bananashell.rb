# Homebrew cask for bananaShell.
cask "bananashell" do
  version "0.2.0"
  sha256 "ff78a4cafef8c04e54c5f81b733544e5b0eb2a09cef0714a2a2e99d7aa3f1e15"

  url "https://github.com/howon-kim/bananaShell/releases/download/v#{version}/bananaShell-#{version}.dmg"
  name "bananaShell"
  desc "Terminal with persistent tmux sessions, grouped grids and a notch terminal"
  homepage "https://github.com/howon-kim/bananaShell"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on formula: "tmux"
  depends_on macos: :ventura

  app "bananaShell.app"

  zap trash: [
    "~/Library/Application Support/bananaShell",
    "~/Library/Logs/bananaShell",
    "~/Library/Preferences/local.bananaShell.plist",
  ]
end
