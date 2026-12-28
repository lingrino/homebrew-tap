cask "peep" do
  version "0.0.81"
  sha256 "d23c0f28523530af9cdf7447bf52f935713d95aca9fefd618593cb6d5b8ec470"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/956739716",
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
