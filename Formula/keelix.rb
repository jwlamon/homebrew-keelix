# Keelix Homebrew formula. Bump version + sha256s on each release.
class Keelix < Formula
  desc "Local-first security scanner for self-hosted infra (host, containers, services, AI/MCP)"
  homepage "https://github.com/jakelamon/keelix"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jakelamon/keelix/releases/download/v#{version}/keelix-darwin-arm64"
      sha256 "9550b3eea126b45f50194650b3328a281ea6d9d7ed18fb4a93d6705dfd4d1595"
    end
    on_intel do
      url "https://github.com/jakelamon/keelix/releases/download/v#{version}/keelix-darwin-amd64"
      sha256 "6c9a40024789366519f6d9f86fa61e01f044542d30bbf37d51dfa7d57e292a71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jakelamon/keelix/releases/download/v#{version}/keelix-linux-arm64"
      sha256 "dbd932187a17cc4772a00697ade5b621b602e6e137ee1a7a13953871c1a83feb"
    end
    on_intel do
      url "https://github.com/jakelamon/keelix/releases/download/v#{version}/keelix-linux-amd64"
      sha256 "97a2d6a0ac451368b7cf529b152b9e2d7299b6dc3f5cf65310489a320a7b64a5"
    end
  end

  def install
    bin.install Dir["keelix-*"].first => "keelix"
  end

  test do
    assert_match "keelix", shell_output("#{bin}/keelix version")
  end
end
