class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.54.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.54.0/difu-0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9deef64ea22ce9d1c4a9c71545aeb15b77a4ff39c152eee6e68f238d3601ea3"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.54.0/difu-0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9db974be371ede633261a2e22944e411730fe6cf955720da7e1f3c6fd949ed0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.54.0/difu-0.54.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c56f0bc8662226484e75b2138a7afb8c8f4bcc294f2489379b3f0e4c37b26cc1"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.54.0/difu-0.54.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a265bbccb73d85684fead743a293ac20bd8c482d0e8908c24715023c34828a0"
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
