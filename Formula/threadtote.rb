class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.3.2/threadtote-0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "de776b1c8a69455e9133fba77895a76cbb68bb09ad03b3e3bd64b8cda09e72b8"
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
