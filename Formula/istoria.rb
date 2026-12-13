class Istoria < Formula
  desc "Bash history finder that forgives typos"
  homepage "https://github.com/ivanouski/istoria/"
  url "https://github.com/ivanouski/istoria/archive/refs/tags/v0.47.0.tar.gz"
  sha256 "58ae85ce85625f63f3c7d50f5793397a6d7acf252b572f9bcc5679003a3d4a62"
  license "MIT"

  bottle do
    root_url "https://github.com/ivanouski/homebrew-tap/releases/download/istoria-0.47.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "aaa529ed344821f07c58854cc3e4b5ded8e285900a6e9d2a0ec50ac394e30643"
    sha256 cellar: :any,                 x86_64_linux: "58b20b559b719d49c841834c5d63c7725885e4ecab09c2cd12e76e1b2ed8b7ff"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    # Sourced from here rather than copied, so each upgrade brings the istoriarc that matches istoria
    pkgshare.install "home/.istoriarc" => "istoriarc"
    bash_completion.install "completions/_istoria" => "istoria"
  end

  def caveats
    <<~EOS
      To bind istoria to your keys, add this to ~/.bashrc:
        [[ -f #{opt_pkgshare}/istoriarc ]] && . #{opt_pkgshare}/istoriarc
      It needs bash 4.0 or later; macOS ships 3.2, see `brew install bash`.
    EOS
  end

  test do
    assert_match "istoria #{version}", shell_output("#{bin}/istoria --version")
  end
end
