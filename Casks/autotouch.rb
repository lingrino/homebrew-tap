cask "autotouch" do
  version "0.0.11"
  sha256 "79b56ffa6f28d07fa4229a3550f44b487ed2615071a2467b72a5e9b7a7921472"

  # Homebrew needs read access to lingrino/apps. HOMEBREW_GITHUB_API_TOKEN
  # takes precedence over the GitHub CLI login.
  url "https://api.github.com/repos/lingrino/apps/releases/assets/924131502",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.credentials}",
      ]
  name "Autotouch"
  desc "Three-finger trackpad swipes: open Chrome, hide the app under the pointer"
  homepage "https://github.com/lingrino/apps/tree/main/autotouch"

  depends_on arch: :arm64

  app "Autotouch.app"

  zap launchctl: "com.lingrino.autotouch.agent"
end
