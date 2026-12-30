class Crabripper < Formula
  desc "Rust port of streamripper: record icecast/shoutcast streams to tracks"
  homepage "https://github.com/qbus00/crabripper"
  license "GPL-2.0-only"

  on_macos do
    on_arm do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.11/crabripper-macos-arm64.tar.gz"
      sha256 "343753d3572d741d83842e01be6de71b2cbe64bb2b298af13adefa61bf6d3f13"
    end
    on_intel do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.11/crabripper-macos-x86_64.tar.gz"
      sha256 "6a6e9169416faa45693aff946f1161aad13f0824a45c9c264884fbd482c51521"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.11/crabripper-linux-arm64.tar.gz"
      sha256 "4a3cd493db940d16ced36d75d7d082bfaeab617b5eed6a7803be67f9c6592083"
    end
    on_intel do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.11/crabripper-linux-amd64.tar.gz"
      sha256 "10a5939c9d33378cf0f543fbc8cd92e4181b67999c7baaf10df016fb9728ed97"
    end
  end

  def install
    bin.install "crabripper"
  end

  test do
    assert_match "crabripper #{version}", shell_output("#{bin}/crabripper --version")
  end
end
