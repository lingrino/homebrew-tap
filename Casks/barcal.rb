cask "barcal" do
  version "0.0.43"
  sha256 "66c58a768a88de0ba2eaa64699bfe91f22c5f4e5be256a2f3b2f69b510374c53"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/944172944",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Barcal"
  desc "Menu bar calendar with natural language event creation"
  homepage "https://seanlingren.com/barcal"

  depends_on arch: :arm64

  app "Barcal.app"

  zap trash: [
    "~/Library/Application Support/Barcal",
    "~/Library/Preferences/com.lingrino.barcal.plist",
  ]
end
