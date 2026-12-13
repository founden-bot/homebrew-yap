cask "yap" do
  version :latest
  sha256 :no_check

  url "https://yapapp.cc/api/desktop/download"
  name "Yap"
  desc "Private on-device voice dictation: hold a key, speak, and the text appears"
  homepage "https://yapapp.cc/mac"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Yap.app"

  zap trash: [
    "~/Library/Application Support/Yap",
    "~/Library/Caches/co.founden.verba.desktop",
    "~/Library/Caches/co.founden.verba.desktop.ShipIt",
    "~/Library/Preferences/co.founden.verba.desktop.plist",
  ]
end
