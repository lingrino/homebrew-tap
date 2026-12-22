cask "fred" do
  version "0.0.52"
  sha256 "31dbb4db84798b2ec5ed49c340a61962d6296e09afc0d91740c68432a9a74b5c"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/924131886",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Fred"
  desc "Launcher and clipboard manager"
  homepage "https://github.com/lingrino/apps/tree/main/fred"

  depends_on arch: :arm64

  app "Fred.app"

  zap trash: "~/Library/Application Support/Fred"
end
