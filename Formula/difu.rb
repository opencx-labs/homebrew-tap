class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.53.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.2/difu-0.53.2-aarch64-apple-darwin.tar.gz"
      sha256 "035d851b24f74be07d27246484de79759c34fc9d74036c2c15be0ae592da1641"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.2/difu-0.53.2-x86_64-apple-darwin.tar.gz"
      sha256 "c4fe78e1b56b940c28adce7be456889580783aaba6c5bc0b2788ef5470304fb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.2/difu-0.53.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a76207a15eb26c5e24377c6e650b0a791aff6f12f18a8a5c23efbb4867f630a1"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.2/difu-0.53.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37959c948d237aa2885c6557ce842db22fad99f8e794e81915ee030e75955463"
    end
  end

  def install
    bin.install "difu"
    libexec.install "DifuNotifications.app" if OS.mac?
  end

  def caveats
    <<~EOS
      Git, GitHub CLI (gh), and Codex CLI must already be on your PATH.
      Authenticate if needed with `gh auth login` and `codex login`.
      Run `difu` to open Agents; switch to Reviews for pull requests.
    EOS
  end

  test do
    assert_match "difu #{version}", shell_output("#{bin}/difu --version")
    assert_match "difu needs an interactive terminal", shell_output("#{bin}/difu 2>&1", 1)
  end
end
