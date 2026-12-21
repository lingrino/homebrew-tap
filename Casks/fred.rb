cask "fred" do
  version "0.0.51"
  sha256 "2b4c77979b6c45c0579756afd3e362f258e8deb1d1328b9ce816acf32359407d"

  # A private repository: the zip comes through the GitHub API with your own access
  # (`gh auth login`, or a HOMEBREW_GITHUB_API_TOKEN that can read lingrino/apps).
  url "https://api.github.com/repos/lingrino/apps/releases/assets/914666634",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.github_cli_token || GitHub::API.credentials}",
      ]
  name "Fred"
  desc "Launcher and clipboard manager"
  homepage "https://github.com/lingrino/apps/tree/main/fred"

  depends_on arch: :arm64

  app "Fred.app"

  zap trash: "~/Library/Application Support/Fred"
end
