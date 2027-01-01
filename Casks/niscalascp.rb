cask "niscalascp" do
  version "2.1.0"
  sha256 "b03400956f9685f27bc4528f17e13ad0bf42c3b57da664e6e945e78645ee0f10"

  url "https://github.com/afifulh/NiscalaSCP/releases/download/v#{version}/NiscalaSCP-#{version}-arm64.dmg"
  name "NiscalaSCP"
  desc "Native dual-pane file transfer client & SSH terminal inspired by WinSCP"
  homepage "https://github.com/afifulh/NiscalaSCP"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "NiscalaSCP.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/NiscalaSCP.app"]
  end

  zap trash: [
    "~/Library/Application Support/NiscalaSCP",
    "~/Library/Preferences/com.niscala.scp.plist",
  ]
end
