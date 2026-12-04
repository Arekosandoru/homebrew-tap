cask "runtray" do
  version "1.0.1"
  sha256 "c82f82effce58536c90baf013df6fe667f0fea387d86f590fe8bc8d24019721b"

  url "https://areko.app/runtray/download/Runtray-#{version}.dmg"
  name "Runtray"
  desc "Menu bar launcher for terminal commands and runbooks"
  homepage "https://areko.app/runtray"

  livecheck do
    url "https://areko.app/runtray/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Runtray.app"

  zap trash: [
    "~/Library/Application Support/Runtray",
    "~/Library/Caches/com.runtray.app",
    "~/Library/HTTPStorages/com.runtray.app",
    "~/Library/Preferences/com.runtray.app.plist",
  ]
end
