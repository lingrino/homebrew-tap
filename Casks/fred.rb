cask "fred" do
  version "0.0.50"
  sha256 "27e0297c6ae2de655e75e7edb1a38cd100d98cae87be9c650db3a8eb9631aa29"

  url "https://github.com/lingrino/fred/releases/download/v#{version}/Fred-#{version}.zip"
  name "Fred"
  desc "Launcher and clipboard manager"
  homepage "https://github.com/lingrino/fred"

  depends_on arch: :arm64

  app "Fred.app"

  zap trash: "~/Library/Application Support/Fred"
end
