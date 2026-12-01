# typed: false
# frozen_string_literal: true

class Vigolium < Formula
  desc "High-fidelity vulnerability scanner fusing agentic AI with native speed"
  homepage "https://vigolium.com"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.9-darwin-arm64.tgz"
      sha256 "30ce1902d92799b98add8d6d9ab93af20a62102568c2143ac1bfba82c813ac6e"
    end
    on_intel do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.9-darwin-x64.tgz"
      sha256 "1f7643812a6a506d46074e96289b09bd2d217e19a6093e85a8b0443d54953ffd"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.9-linux-arm64.tgz"
      sha256 "a401762c90ed4a13435e8dcd77808951f4cb34e7728993b526c075e7fcf53c41"
    end
    on_intel do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.9-linux-x64.tgz"
      sha256 "1fd1ca75280ee9b12a4d1e866d5362e38415f2253275ac85c3270dac4508e75d"
    end
  end

  def install
    # Each npm platform package ships the native binary gzipped at
    # vendor/<platform-tag>/vigolium.gz; decompress it and install the binary.
    gz = Dir["vendor/*/vigolium.gz"].first
    raise "vigolium.gz not found in tarball" if gz.nil?

    system "gunzip", gz
    bin.install gz.delete_suffix(".gz")
  end

  test do
    assert_match "vigolium", shell_output("#{bin}/vigolium --help")
  end
end
