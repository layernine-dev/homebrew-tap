cask "oxyglobin" do
  version "0.1.0"
  sha256 "299714feb282d28b99a8a8ddb9d5bc11b282a3897defd5dfcec4a85f31d48238"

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
  depends_on macos: ">= :sequoia"

  app "Oxyglobin.app"

  uninstall quit: "dev.layernine.oxyglobin"

  zap trash: [
    "~/Library/Application Support/Oxyglobin",
    "~/Library/Caches/Oxyglobin",
    "~/Library/Preferences/dev.layernine.oxyglobin.plist",
  ]
end
