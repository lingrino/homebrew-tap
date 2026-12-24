cask "coffee" do
  version "0.0.3"
  sha256 "bd1a5b56a981ff3b5cfc3fefc93e1b929f87da02fefaae4573500908456b8602"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/934034215",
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
