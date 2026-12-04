cask "runtray" do
  version "1.0.3"
  sha256 "6371737de40f192453528aa604402ea4d195eab7d3ecf1554eb99d73524b7634"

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
