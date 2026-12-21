cask "barcal" do
  version "0.0.39"
  sha256 "0bf01a2da335e8873b5ffab721dfc1fb9da0887518a9332e58ab866043f33199"

  # A private repository: the zip comes through the GitHub API with your own access
  # (`gh auth login`, or a HOMEBREW_GITHUB_API_TOKEN that can read lingrino/apps).
  url "https://api.github.com/repos/lingrino/apps/releases/assets/914666270",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.github_cli_token || GitHub::API.credentials}",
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
