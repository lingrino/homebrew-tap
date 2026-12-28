cask "leaf" do
  version "0.0.3"
  sha256 "547a3b2598c9f9f60dcdaf6183efc463f23ce975b7a47871c64320f39e920bc2"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/956739375",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Leaf"
  desc "Native Markdown viewer and editor"
  homepage "https://github.com/lingrino/apps/tree/main/leaf"

  depends_on arch: :arm64

  app "Leaf.app"

  zap trash: "~/Library/Preferences/com.lingrino.leaf.plist"
end
