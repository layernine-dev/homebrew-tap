cask "oxyglobin" do
  version "0.8.1"
  sha256 "0470abeb7e602a4dfb875c6dc87f220dcb357171dc2a09b3f96e03f7e11e37f2"

  url "https://github.com/layernine-dev/oxyglobin/releases/download/v#{version}/Oxyglobin-#{version}.dmg"
  name "Oxyglobin"
  desc "Launcher, paste history and text expander"
  homepage "https://github.com/layernine-dev/oxyglobin"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Oxyglobin.app"

  uninstall quit: "dev.layernine.oxyglobin"

  zap trash: [
    "~/Library/Application Support/Oxyglobin",
    "~/Library/Caches/Oxyglobin",
    "~/Library/Preferences/dev.layernine.oxyglobin.plist",
  ]
end
