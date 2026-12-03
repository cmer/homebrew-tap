cask "ntfy-client" do
  version "0.2.0"
  sha256 "a4456f9bcbb086101dba62ecffda38b3cb3107dbc62326bb1fe8efc11191be9c"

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
