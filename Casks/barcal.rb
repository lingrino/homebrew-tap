cask "barcal" do
  version "0.0.35"
  sha256 "9f47c7568be1071a40e60a0e5195ffa03854c65ea95fdcb1a21f3c10cdf8eda4"

  # A private repository: the zip comes through the GitHub API with your own access
  # (`gh auth login`, or a HOMEBREW_GITHUB_API_TOKEN that can read lingrino/apps).
  url "https://api.github.com/repos/lingrino/apps/releases/assets/854329383",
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
