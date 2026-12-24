cask "podbag-desktop" do
  version "0.6.1"
  sha256 "190ea6482a5507d632a23d7ebc3f66985f92e450fd87836b7323448e57ffac8b"

  url "https://github.com/SteelCrab/podbag/releases/download/v#{version}/podbag-desktop-aarch64-macos.dmg"
  name "Podbag Desktop"
  desc "Desktop app for containers and images"
  homepage "https://podbag.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "podbag.app"

  uninstall quit: "io.github.steelcrab.podbag"

  zap trash: [
    "~/Library/Application Support/io.github.steelcrab.podbag",
    "~/Library/Caches/io.github.steelcrab.podbag",
    "~/Library/WebKit/io.github.steelcrab.podbag",
  ]

  caveats <<~EOS
    Podbag Desktop is not notarized by Apple. The first time, open it once, then go to
    System Settings > Privacy & Security and click Open Anyway.

    Images, containers and volumes stay in ~/.podbag after an uninstall.
  EOS
end
