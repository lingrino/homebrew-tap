cask "remotetv" do
  version "0.0.21"
  sha256 "cb1d678a5042501766db02501168919d0ff6c404b720fea7cde3e76b309d5f41"

  # A private repository: the zip comes through the GitHub API with your own access
  # (`gh auth login`, or a HOMEBREW_GITHUB_API_TOKEN that can read lingrino/apps).
  url "https://api.github.com/repos/lingrino/apps/releases/assets/914666172",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.github_cli_token || GitHub::API.credentials}",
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
