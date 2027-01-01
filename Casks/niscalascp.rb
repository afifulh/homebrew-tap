cask "niscalascp" do
  version "2.0.4"
  sha256 "43e0c2b6f955cb1b65b6abf8016d8262df3bed017d3261855ed0d50672fa2315"

  url "https://github.com/afifulh/NiscalaSCP/releases/download/v#{version}/NiscalaSCP-#{version}-arm64.dmg"
  name "NiscalaSCP"
  desc "Native dual-pane file transfer client & SSH terminal inspired by WinSCP"
  homepage "https://github.com/afifulh/NiscalaSCP"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "NiscalaSCP.app"

  # rubocop:disable Cask/InstallSteps -- postflight lama dipertahankan. Migrasi ke postflight_steps sebelum 2027-12-11 (tenggat Homebrew untuk tap pihak ketiga). Keputusan owner 2027-01-01.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/NiscalaSCP.app"]
  end
  # rubocop:enable Cask/InstallSteps

  zap trash: [
    "~/Library/Application Support/NiscalaSCP",
    "~/Library/Preferences/com.niscala.scp.plist",
  ]
end
