class Openfd < Formula
  desc "lsof that answers instantly: fast, streaming file-descriptor scanner for Linux"
  homepage "https://github.com/saromanov/openfd"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/saromanov/openfd/releases/download/v#{version}/openfd-x86_64-linux"
      sha256 "df5cde744a2a091982f5d2ddc13510ed576e802cbc61d48c443dab607b952c45"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/saromanov/openfd/releases/download/v#{version}/openfd-aarch64-linux"
      sha256 "ee887f80b2e3cd34a4d0d4fd41c2e32d41d2cb4996626d328b929f5bbe67f2d0"
    end
  end

  def install
    binary = Hardware::CPU.intel? ? "openfd-x86_64-linux" : "openfd-aarch64-linux"
    bin.install binary => "openfd"
  end
end
