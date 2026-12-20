class Difu < Formula
  desc "Codex agents and guided pull request reviews in the terminal"
  homepage "https://github.com/opencx-labs/homebrew-tap"
  version "0.56.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.56.0/difu-0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "729fc9851bc1feb2918ff9b897a5baef58ca6646ce1b4beeddc7770ed83c4ca7"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.56.0/difu-0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "8bcfe01d4499db6d314c420b4284e217157bab4f84bf323edb916427747266ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.56.0/difu-0.56.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f67bc97b6f87023f35052f9e7b8c19f90fe153088783de030365d3746f168e1a"
    end
    on_intel do
      url "https://github.com/opencx-labs/homebrew-tap/releases/download/difu-v0.56.0/difu-0.56.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ebb4d08f63aba2b7f8bc03ec01fa78e5296a9c29b5435c153beb74c6adcdf73b"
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
