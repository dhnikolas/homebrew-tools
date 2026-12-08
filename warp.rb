
class Warp < Formula
  desc "Tool for quick clone layouts repo"
  homepage "https://github.com/dhnikolas/warp"
  url "https://github.com/dhnikolas/warp/releases/download/v0.0.5/warp-v0.0.5-osx.tar.gz"
  sha256 "eb9457055c47f943f04e41ac17928bca085d5efd1403c1f18fe4fbb0cbfc7a15"

  def install
    out_file = File.new("#{Dir.home}/.warp.yaml", "w")
    out_file.puts("{}")
    bin.install "warp"
  end

  test do
    system "#{bin}/warp", "--version"
  end
end
