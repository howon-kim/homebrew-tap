# Homebrew cask for bananaShell.
cask "bananashell" do
  version "0.6.0"
  sha256 "0d1328f2c269ca11f0c7a24142a4d9fac0edc064e57dc8d57807fffed1e4bf46"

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
