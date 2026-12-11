class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/ThreadTote/releases/download/v0.4.16/threadtote-0.4.16-macos-arm64.tar.gz"
  version "0.4.16"
  sha256 "3e16422662a3ede2fb98955caf44bf8feda1dc03eecd8362d5ca6bfa90606637"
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
