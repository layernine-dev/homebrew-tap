cask "oxyglobin" do
  version "0.10.1"
  sha256 "cd7f98491616617b1ce6790d961cc0667114ea7e51f2b5fd3ee5f1d72d4eb3c4"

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
