class Crabripper < Formula
  desc "Rust port of streamripper: record icecast/shoutcast streams to tracks"
  homepage "https://github.com/qbus00/crabripper"
  license "GPL-2.0-only"

  on_macos do
    on_arm do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.9/crabripper-macos-arm64.tar.gz"
      sha256 "d8d1379bfac733560905eea202237c7d7c5196583be5e9c1c576a999f982413f"
    end
    on_intel do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.9/crabripper-macos-x86_64.tar.gz"
      sha256 "66f62485a5f5d46bc55b4786945fdc8b7a34ae1677a88dbc6e20f7406ff2bbd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.9/crabripper-linux-arm64.tar.gz"
      sha256 "c4e7eebf51c8dd5379728df21a03cafd3cb4deb8801021eb6c4ece9d8cff2367"
    end
    on_intel do
      url "https://github.com/qbus00/crabripper/releases/download/v0.1.9/crabripper-linux-amd64.tar.gz"
      sha256 "1a97c9678b9059c6aba3ebe7b0addff31abcab223a76b0e61240a3918e1038d7"
    end
  end

  def install
    bin.install "crabripper"
  end

  test do
    assert_match "crabripper #{version}", shell_output("#{bin}/crabripper --version")
  end
end
