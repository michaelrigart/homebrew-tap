cask "linger" do
  version "20261130-1218"
  sha256 "a312c74607a23d73cc8424c34569a18166e940ddac3b2127ea9f3bb422c795b8"

  url "https://github.com/michaelrigart/linger/releases/download/#{version}/Linger-#{version}.zip"
  name "Linger"
  desc "Keeps the computer active without blocking light/dark switching"
  homepage "https://github.com/michaelrigart/linger"

  livecheck do
    url :url
    regex(/^(\d{8}-\d{4})$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Linger.app"

  uninstall quit: "com.michaelrigart.linger"

  zap trash: ["~/Library/Application Scripts/com.michaelrigart.linger", "~/Library/Containers/com.michaelrigart.linger"]

  caveats <<~EOS
    Linger is signed but not notarized, so macOS blocks its first launch.
    After the first install, open System Settings > Privacy & Security and
    choose "Open Anyway" for Linger. Upgrades should not need this again.

    Then click "Allow..." in Linger's menu and switch Linger on in
    System Settings > Privacy & Security > Accessibility. You only need to
    do this once.
  EOS
end
