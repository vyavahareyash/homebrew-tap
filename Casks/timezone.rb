cask "timezone" do
  version "1.0.0"
  sha256 "8849a8bfad8f2f5ca9276f5c40b0dc99a80d4f5a8c6c1fe4406c6ee5e8ea508e"

  url "https://github.com/vyavahareyash/Timezone/releases/download/v#{version}/Timezone.dmg"
  name "Timezone"
  desc "Menu bar app for picking meeting times across time zones"
  homepage "https://github.com/vyavahareyash/Timezone"

  depends_on macos: :tahoe

  app "Timezone.app"

  # Not notarized (no Apple Developer membership): clear quarantine so it opens without the Open Anyway step.
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Timezone.app"]
  end

  uninstall quit: "com.vyavahareyash.Timezone"

  zap trash: "~/Library/Preferences/com.vyavahareyash.Timezone.plist"
end
