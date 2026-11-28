cask "rundmg" do
  version "2.0.2"
  sha256 "d5518862097f827fe7b90c4b13054785634957dd10503f4a18e0d55de8cdaf60"

  url "https://apps.bloomworks.org/rundmg/releases/#{version}/rundmg-#{version}.dmg"
  name "RunDMG"
  desc "Install applications from disk images with one click"
  homepage "https://www.rundmg.app"

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "RunDMG.app"

  zap trash: [
    "~/Library/Caches/org.bloomworks.rundmg",
    "~/Library/HTTPStorages/org.bloomworks.rundmg",
    "~/Library/Preferences/org.bloomworks.rundmg.plist",
    "~/Library/Saved Application State/org.bloomworks.rundmg.savedState",
  ]
end
