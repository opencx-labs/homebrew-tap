class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.53.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.0/difu-0.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "297722b6ae92de235b11c02d47d8283b3b81c96e2ef1b6dc2df2407da7a9fa65"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.0/difu-0.53.0-x86_64-apple-darwin.tar.gz"
      sha256 "6b28cf45b35c2bf48bcdb28538fa04df593563c21825403eab7d3b5baee4eff8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.0/difu-0.53.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1f0ed3577f9b7ae3f34061d97d451e1d686a72b10b71182a0aaca04dbd639330"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.0/difu-0.53.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed91dbe601b3f44066c852c720c97c82edb59cf089c99026d53ea37a1e659f6e"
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
