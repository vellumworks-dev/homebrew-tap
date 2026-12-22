cask "markwell" do
  arch arm: "-arm64", intel: ""

  version "1.0.1"
  sha256 arm:   "ce34b8675c30432bfdbcf2d404eec1cf52895a6ed6e533faa4b2d521473f0487",
         intel: "d085c3cbcb9fdc539e252c7571de7ed50d6081b102706044534125f61910185b"

  url "https://github.com/vellumworks-dev/markwell-releases/releases/download/v#{version}/Markwell-#{version}#{arch}.dmg"
  name "Markwell"
  desc "Offline-first Markdown reader, visual/split editor, and native vector PDF exporter"
  homepage "https://vellumworks.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Markwell.app"

  caveats <<~EOS
    Markwell v#{version} is currently unsigned while Apple notarization is pending.
    If macOS Gatekeeper blocks opening it, install with --no-quarantine or run:
      xattr -cr /Applications/Markwell.app
  EOS

  zap trash: [
    "~/Library/Application Support/Markwell",
    "~/Library/Preferences/dev.vellumworks.markwell.plist",
    "~/Library/Saved Application State/dev.vellumworks.markwell.savedState",
  ]
end
