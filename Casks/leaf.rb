cask "leaf" do
  version "0.0.4"
  sha256 "fc91168889ba6fa65e17ba421cf9dec2cc0281f528ed401662dd1c15dc705c89"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/976246548",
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
