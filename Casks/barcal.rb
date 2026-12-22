cask "barcal" do
  version "0.0.40"
  sha256 "e62c2476a6b4e8cbd2c46d7cd219d69f74cef415e5d0cd0fc63f1499d29b0cc6"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/924131839",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Barcal"
  desc "Menu bar calendar that syncs directly with Google Calendar"
  homepage "https://seanlingren.com/barcal"

  depends_on arch: :arm64

  app "Barcal.app"

  zap trash: [
    "~/Library/Application Support/Barcal",
    "~/Library/Preferences/com.lingrino.barcal.plist",
  ]
end
