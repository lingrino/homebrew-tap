cask "barcal" do
  version "0.0.41"
  sha256 "6bc03f49e49ef74625fe4f7f3289d2321b5048e28b577689c49f66f5b1eedcd5"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/930632113",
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
