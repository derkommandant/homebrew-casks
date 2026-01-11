cask "glidex" do
  version "3.9.0"
  sha256 :no_check

  url "https://dlcdnets.asus.com/pub/ASUS/nb/Apps_for_Mac/GlideX-Mac.dmg"
  name "ASUS GlideX"
  desc "Cross-device screen sharing and collaboration tool"
  homepage "https://www.asus.com/content/GlideX/"

  livecheck do
    url :url
    strategy :extract_plist
  end

  app "GlideX.app"

  zap trash: [
    "~/Library/Application Scripts/com.asus.GlideX-Mac",
    "~/Library/Application Scripts/com.asus.GlideX-Mac.GDXMacShareExtension",
    "~/Library/Caches/com.asus.GlideX-Mac",
    "~/Library/Caches/com.asus.GlideX-Mac_bi.sqlite",
    "~/Library/Caches/com.asus.GlideX-Mac_bi.sqlite-shm",
    "~/Library/Caches/com.asus.GlideX-Mac_bi.sqlite-wal",
    "~/Library/Caches/com.asus.GlideX-Mac_glidex.sqlite",
    "~/Library/Caches/com.asus.GlideX-Mac_glidex.sqlite-shm",
    "~/Library/Caches/com.asus.GlideX-Mac_glidex.sqlite-wal",
    "~/Library/Containers/com.asus.GlideX-Mac",
    "~/Library/Group Containers/group.asus.GlideX",
    "~/Library/HTTPStorages/com.asus.GlideX-Mac",
    "~/Library/Logs/GlideX",
    "~/Library/Preferences/com.asus.GlideX-Mac.plist",
  ]
end
