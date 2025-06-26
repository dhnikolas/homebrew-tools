
class Warp < Formula
  desc "Tool for quick clone layouts repo"
  homepage "https://github.com/dhnikolas/warp"
  url "https://github.com/dhnikolas/warp/releases/download/v0.0.3/warp-v0.0.3-osx.tar.gz"
  sha256 "eaf86ab5c6fa21e78a5c95be0ce8019ff0171a9d65b8f630e7dc90432ecd4790"

  def install
    out_file = File.new("#{Dir.home}/.warp.yaml", "w")
    out_file.puts("{}")
    bin.install "warp"
  end

  test do
    system "#{bin}/warp", "--version"
  end
end
