
class Warp < Formula
  desc "Tool for quick clone layouts repo"
  homepage "https://github.com/dhnikolas/warp"
  url "https://github.com/dhnikolas/warp/releases/download/v0.0.4/warp-v0.0.4-osx.tar.gz"
  sha256 "7a1fd0da70a55fe5e1caf148d3d70efe75dfff47c3951f812f0a3b44f7296a71"

  def install
    out_file = File.new("#{Dir.home}/.warp.yaml", "w")
    out_file.puts("{}")
    bin.install "warp"
  end

  test do
    system "#{bin}/warp", "--version"
  end
end
