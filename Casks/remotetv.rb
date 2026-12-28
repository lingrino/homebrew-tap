cask "remotetv" do
  version "0.0.24"
  sha256 "f294a78a71d4edee7f38efcf9ef99932e14877c0c5e8bb45454352627bf37fc0"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/956818151",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "RemoteTV"
  desc "Apple TV remote"
  homepage "https://github.com/lingrino/apps/tree/main/remotetv"

  depends_on arch: :arm64

  app "RemoteTV.app"

  zap trash: [
    "~/.local/bin/tvctl",
    "~/Library/Application Support/RemoteTV",
    "~/Library/Preferences/com.lingrino.remotetv.plist",
  ]
end
