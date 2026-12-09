cask "wave-ai" do
  version "2.3.6"
  sha256 "08550cf64046b1581b34d894c06aa30e5c82ac1c69a34d428aadfa10867c215b"

  url "https://j2i8lgdonziyik2f.public.blob.vercel-storage.com/Wave-AI-Desktop-#{version}-mac-universal.dmg"
  name "Wave AI"
  desc "AI note taker for meetings, calls and conversations"
  homepage "https://wave.co/"

  livecheck do
    url "https://app.wave.co/api/desktop-beta?os=mac",
        header: "X-Requested-With: XMLHttpRequest"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Wave AI Desktop.app"

  zap trash: [
    "~/Library/Application Support/wave-meeting-recorder",
    "~/Library/Caches/com.ma.waveapp.desktop",
    "~/Library/Caches/com.ma.waveapp.desktop.ShipIt",
    "~/Library/Caches/wave-meeting-recorder-updater",
    "~/Library/HTTPStorages/com.ma.waveapp.desktop",
    "~/Library/Logs/Wave AI",
    "~/Library/Preferences/com.ma.waveapp.desktop.plist",
    "~/Library/Saved Application State/com.ma.waveapp.desktop.savedState",
  ]
end
