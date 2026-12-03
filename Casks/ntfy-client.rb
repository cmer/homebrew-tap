cask "ntfy-client" do
  version "0.2.1"
  sha256 "61c8844f2199807dc82d8d51d3cd601a2003d8348a3435176976190c35748d99"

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
