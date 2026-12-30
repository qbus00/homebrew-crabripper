class Crabripper < Formula
  desc "Rust port of streamripper: record icecast/shoutcast streams to tracks"
  homepage "https://github.com/qbus00/crabripper"
  license "GPL-2.0-only"

  on_macos do
    on_arm do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.10/crabripper-macos-arm64.tar.gz"
      sha256 "228d5ec69f47e769be654b5123d86ff415867371b3e7d6fb97aef81914a2c789"
    end
    on_intel do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.10/crabripper-macos-x86_64.tar.gz"
      sha256 "47e87f630dc5ab44490b667c7abf8606a6c7f2b55f12ef1566e35fb24872e9d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.10/crabripper-linux-arm64.tar.gz"
      sha256 "38a44bc0f507f8ccaa2f152efb1f07674b965192761a7ebf7f3ba231a5335809"
    end
    on_intel do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.10/crabripper-linux-amd64.tar.gz"
      sha256 "c0b5d25b22ad31b82c9a6c7905e5f06b690abe275c45bc15f7d4ac40482e7cf3"
    end
  end

  def install
    bin.install "crabripper"
  end

  test do
    assert_match "crabripper #{version}", shell_output("#{bin}/crabripper --version")
  end
end
