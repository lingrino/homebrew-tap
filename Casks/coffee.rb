cask "coffee" do
  version "0.0.5"
  sha256 "e9673d751813420901dd07dd6a5fc3a488c6bfc353bed265af88f34c7354df5a"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/936996413",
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
