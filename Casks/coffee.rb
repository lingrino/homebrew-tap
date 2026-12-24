cask "coffee" do
  version "0.0.4"
  sha256 "234b1b94de46917900529656da5a78a9d69846ed589847f9031af8ca74d699a5"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/936645733",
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
