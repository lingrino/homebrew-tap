cask "coffee" do
  version "0.0.6"
  sha256 "c41fd112241ea338c46f3694c0dddf41e81d95be8e9d282aacc4de89ca360faa"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/938525743",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Coffee"
  desc "Menu bar and CLI utility to prevent idle sleep"
  homepage "https://github.com/lingrino/apps/tree/main/coffee"

  depends_on arch: :arm64

  app "Coffee.app"
  binary "#{appdir}/Coffee.app/Contents/MacOS/Coffee", target: "coffee"

  zap trash: "~/Library/Preferences/com.lingrino.coffee.plist"
end
