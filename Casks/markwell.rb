cask "markwell" do
  arch arm: "-arm64", intel: ""

  version "1.0.0"
  sha256 arm:   "784c0bc4d0140d8bc6a52db0edae5729207f47df3056258452a3dcc218d55d3e",
         intel: "db153f868ecf700a5fc92bee2fc1b3fd323d3459ac1823d113449b3e773cba23"

  url "https://github.com/vellumworks-dev/markwell-releases/releases/download/v#{version}/Markwell-#{version}#{arch}.dmg",
      verified: "github.com/vellumworks-dev/markwell-releases/"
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
