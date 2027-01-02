cask "oxyglobin" do
  version "0.9.1"
  sha256 "f49a95f13f027717cbbd3fca3a189a690e138782b13c7ee24751db57da796624"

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
  depends_on macos: :tahoe

  app "Oxyglobin.app"

  uninstall quit: "dev.layernine.oxyglobin"

  zap trash: [
    "~/Library/Application Support/Oxyglobin",
    "~/Library/Caches/Oxyglobin",
    "~/Library/Preferences/dev.layernine.oxyglobin.plist",
  ]
end
