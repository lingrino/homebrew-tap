cask "fred" do
  version "0.0.53"
  sha256 "8188f2eacb4b52db85b6c66334a2de90bab12b833289bb39f248be6bb4c0fc18"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/930213738",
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
