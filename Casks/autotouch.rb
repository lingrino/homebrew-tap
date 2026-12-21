cask "autotouch" do
  version "0.0.10"
  sha256 "821212877e1b8cda5773d626fcfc162d51306ace4c347e17fb4956c33263aa56"

  # A private repository: the zip comes through the GitHub API with your own access
  # (`gh auth login`, or a HOMEBREW_GITHUB_API_TOKEN that can read lingrino/apps).
  url "https://api.github.com/repos/lingrino/apps/releases/assets/914664430",
      header: [
        "Accept: application/octet-stream",
        "Authorization: Bearer #{GitHub::API.github_cli_token || GitHub::API.credentials}",
      ]
  name "Autotouch"
  desc "Three-finger trackpad swipes: open Chrome, hide the app under the pointer"
  homepage "https://github.com/lingrino/apps/tree/main/autotouch"

  depends_on arch: :arm64

  app "Autotouch.app"

  zap launchctl: "com.lingrino.autotouch.agent"
end
