cask "peep" do
  version "0.0.78"
  sha256 "44274ce1ba27df062819c4f747dd1585140deecc6123ccc02712dfa439e428c3"

  # A private repository: the zip comes through the GitHub API with your own access
  # (`gh auth login`, or a HOMEBREW_GITHUB_API_TOKEN that can read lingrino/apps).
  url "https://api.github.com/repos/lingrino/apps/releases/assets/914665746",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.github_cli_token || GitHub::API.credentials}",
      ]
  name "Peep"
  desc "Quick Look previews for source code and Markdown"
  homepage "https://github.com/lingrino/apps/tree/main/peep"

  depends_on arch: :arm64

  app "Peep.app"

  zap launchctl: "com.lingrino.peep.agent"
end
