class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.58.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.0/difu-0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "d412c9e0bd1f1311fd8fc25f39a58cde5b14348b28d8dfea5faa766cbd486ab5"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.0/difu-0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a7490f01206185c5d4fe0cde6ea045e4ece12720253220dfb1ea340d8960576"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.0/difu-0.58.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d19dc4f12e0ca7b516c9524b3df6a250460812ba022b446fa08f8be9cfb85d5"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.0/difu-0.58.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8331790e9df81062c69494f4c4bf0a6112a865f2dc6b808452e56f02a437ad1"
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
