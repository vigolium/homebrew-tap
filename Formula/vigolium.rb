# typed: false
# frozen_string_literal: true

class Vigolium < Formula
  desc "High-fidelity vulnerability scanner fusing agentic AI with native speed"
  homepage "https://vigolium.com"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.6.0-darwin-arm64.tgz"
      sha256 "627d88225c28c3aeadab7d06d55dfab2fea9d5ec44cc2c58395fc99ffa590a9b"
    end
    on_intel do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.6.0-darwin-x64.tgz"
      sha256 "7b7084341bb0b8e7573e51af17764414e5b7e6e49637f39609bc3372595d7bd7"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.6.0-linux-arm64.tgz"
      sha256 "3072b2f438961f0890eaea66a373ec1c2f41596bcdc1a5919ee5a2d9b4b7ad08"
    end
    on_intel do
      url "https://registry.npmjs.org/@vigolium/vigolium/-/vigolium-0.6.0-linux-x64.tgz"
      sha256 "f762323071f6efc03a7ff9d55ae825da317985fba1b9cccc7df8364f1740d87d"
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
