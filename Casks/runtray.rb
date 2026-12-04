cask "runtray" do
  version "1.0.2"
  sha256 "d21263600707c1869bb51f467d21c18b5ed31a0ebc6bae87ad5be240c565f67c"

  url "https://areko.app/runtray/download/Runtray-#{version}.dmg"
  name "Runtray"
  desc "Menu bar launcher for terminal commands and runbooks"
  homepage "https://areko.app/runtray"

  livecheck do
    url "https://areko.app/runtray/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :ventura

  app "Runtray.app"

  zap trash: [
    "~/Library/Application Support/Runtray",
    "~/Library/Caches/com.runtray.app",
    "~/Library/HTTPStorages/com.runtray.app",
    "~/Library/Preferences/com.runtray.app.plist",
  ]
end
