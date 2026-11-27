# typed: false
# frozen_string_literal: true

class Vigolium < Formula
  desc "High-fidelity vulnerability scanner fusing agentic AI with native speed"
  homepage "https://vigolium.com"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.8-darwin-arm64.tgz"
      sha256 "4a49383c9c33f8d516ebe6a7d363ba7e191dde1db3ec08f736a8efc0513da01f"
    end
    on_intel do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.8-darwin-x64.tgz"
      sha256 "e0c71277f53dc1c3d08cd1b28b268da12e5fbd72a0a0538559a9c99b60ee1a03"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.8-linux-arm64.tgz"
      sha256 "f80ae5d38b04b803231c46aa41ce71cef2f5b3fa2c5d0fd101be2636f4a7db41"
    end
    on_intel do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.5.8-linux-x64.tgz"
      sha256 "161d782de64e8d7eed922b32ec480f11aebf775618aa9cd312cb61d3c96c7b27"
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
