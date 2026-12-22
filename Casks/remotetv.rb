cask "remotetv" do
  version "0.0.22"
  sha256 "025c54b2d34f5e7f3480d569c31c2dd688d8df01c335d9bd8db05bd831af1a01"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/924132933",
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
