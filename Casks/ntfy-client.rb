cask "ntfy-client" do
  version "0.1.1"
  sha256 "26712ff77c197ea5b7a238170124d4d0298184afcffdea5889730e71730d9b7b"

  url "https://github.com/cmer/ntfy-macos/releases/download/v#{version}/ntfy-Client-#{version}.zip"
  name "ntfy Client"
  desc "Menu bar client for ntfy push notifications"
  homepage "https://github.com/cmer/ntfy-macos"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "ntfy Client.app"

  zap trash: [
    "~/Library/Application Scripts/org.bloomworks.ntfy",
    "~/Library/Containers/org.bloomworks.ntfy",
  ]
end
