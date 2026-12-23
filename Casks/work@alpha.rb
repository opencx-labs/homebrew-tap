cask "work@alpha" do
  version "0.1.0-alpha.61"
  sha256 "4dd6b11679b82ddf19dd1df9ae896a1df1a968e1e50889b4e972af6dffbe3780"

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
