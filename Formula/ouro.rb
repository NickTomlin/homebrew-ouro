class Ouro < Formula
  desc "A golden test runner for language hackers"
  homepage "https://github.com/NickTomlin/ouro"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NickTomlin/ouro/releases/download/v0.2.0/ouro-macos-aarch64"
      sha256 "394a6aea2318bc765083fa9c55000374c9bf307caa7a30e3e38a6b19fe9f1166"
    end
    on_intel do
      url "https://github.com/NickTomlin/ouro/releases/download/v0.2.0/ouro-macos-x86_64"
      sha256 "d153e7c5eee67dca5f261e4488f2dea7ea44ad00ea64d5295dc0af208cd2b431"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NickTomlin/ouro/releases/download/v0.2.0/ouro-linux-x86_64"
      sha256 "d5e22a1c6e1704d7d3f0838ab87a47e299b5441850b244c1af6d5dafb9996eaf"
    end
  end

  def install
    bin.install Dir["ouro-*"].first => "ouro"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ouro --version")
  end
end
