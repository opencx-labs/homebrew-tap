cask "work@alpha" do
  version "0.1.0-alpha.65"
  sha256 "32d8d32f0defa3eb94063265087321f2ea15136f2d6326117ca6133b6bbd8e99"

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
