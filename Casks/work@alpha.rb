cask "work@alpha" do
  version "0.1.0-alpha.58"
  sha256 "41911fa70d184723b5da5e755f31494010afac394b4e8f0ccd3a4f55d868655b"

  url "https://downloads.opencx.work/desktop/#{version}/Work-#{version}-arm64.dmg"
  name "Work"
  desc "Local-first workspace for projects, agents, workflows, and apps"
  homepage "https://work.software/"

  auto_updates true
  conflicts_with cask: "work"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Work.app"

  zap trash: [
    "~/Library/Application Support/Work",
    "~/Library/Logs/Work",
    "~/Library/Preferences/software.work.desktop.plist",
    "~/Library/Saved Application State/software.work.desktop.savedState",
  ]
end
