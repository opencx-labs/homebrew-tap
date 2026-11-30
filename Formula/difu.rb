class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.53.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.1/difu-0.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "01983f76c11ad131333af9f067cb778c604164ed4e683056b23817351d3b8a0c"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.1/difu-0.53.1-x86_64-apple-darwin.tar.gz"
      sha256 "23e5e85e71189bf24a7bfc77584946146db1415364a6f0b787736cac5bc3ed9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.1/difu-0.53.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29b106fb6f77da2e8b71c8ff81a2f0aac07c4943104c86ff0dd86601adfca060"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.53.1/difu-0.53.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f40588806c4c6e1d8511c4ab4f4e8c7f7bf3c431377f0ef2ebb080d9fcaa452c"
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
