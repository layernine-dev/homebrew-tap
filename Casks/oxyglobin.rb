cask "oxyglobin" do
  version "0.5.0"
  sha256 "ed5b23cacc819b646294c9c4013f53c7bdbf73fc0037df3536f0deee06cc8677"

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
