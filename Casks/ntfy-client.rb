cask "ntfy-client" do
  version "0.1.0"
  sha256 "5e675d8c06d0f2e145ac3e0bbd2f4e4ad39bf119cf1edf8697bd002c240db0b5"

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
