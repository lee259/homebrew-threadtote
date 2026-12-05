class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.3.1/threadtote-0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "356049dc19be02faf5e3cd989adf086e21cd834b32e0002d7f55d681d08a2946"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  def install
    bin.install "threadtote"
  end

  test do
    assert_equal "threadtote #{version}", shell_output("#{bin}/threadtote --version").strip
  end
end
