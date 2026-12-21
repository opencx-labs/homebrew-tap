class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.57.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.57.0/difu-0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "b59619699cddc7c25e13c63cc44c354e402fdba0fbff998941f27da299477711"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.57.0/difu-0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "0e00112b6a7df669f10f60de26efa6d94adf3fafa0d308fc52bbd8a41ae6c3e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.57.0/difu-0.57.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74686a08fbd31a6e6c4e4dd6318750a3c2c369865b3eb51beb7f8d503800a87b"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.57.0/difu-0.57.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64dc5dade74178b462afff347e9d399f6f9001f8d9bbb7250853e526a471780a"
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
