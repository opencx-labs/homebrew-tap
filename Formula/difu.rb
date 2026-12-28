class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.58.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.2/difu-0.58.2-aarch64-apple-darwin.tar.gz"
      sha256 "6b000ee9fb8d36666e07c1639693ac5b5372364d943637e5abf3a875b6598e2d"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.2/difu-0.58.2-x86_64-apple-darwin.tar.gz"
      sha256 "e38bba884ab0641aee2a38455b14d905bfbebb092a9e1464beab3c280ea51ff6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.2/difu-0.58.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "404510667de77fa8e5fd48b4c7e873c80e818b50882d4f2f4c30cc5c3ec3cf1d"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.58.2/difu-0.58.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb521a150d068fdaa98c8186fdd7715c8f4c66b0f9ef881abccb6f54cb158824"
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
