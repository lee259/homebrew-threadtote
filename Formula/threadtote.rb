class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.3.0/threadtote-0.3.0-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "c9073138dc6d0a7f45a0fff9c5d872459ad1996fbab0660d8f7b302b85c8c435"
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
