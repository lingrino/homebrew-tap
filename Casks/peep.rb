cask "peep" do
  version "0.0.82"
  sha256 "30ce2838d925a6e1e7afc74211ab7286581b4572bca9eb7017764a83b8ca17b7"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/976246188",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Peep"
  desc "Quick Look previews for source code and Markdown"
  homepage "https://github.com/lingrino/apps/tree/main/peep"

  depends_on arch: :arm64

  app "Peep.app"

  zap launchctl: "com.lingrino.peep.agent"
end
