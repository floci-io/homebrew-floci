class Floci < Formula
  desc "Official CLI for the Floci local AWS emulator"
  homepage "https://floci.io"
  version "1.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.4/floci-darwin-arm64"
      sha256 "3ec68e9cc91b11479ce21878f74ef0ab1ed75c5f3617559cb3f9a3d74e5a8576"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.4/floci-darwin-amd64"
      sha256 "650a79d10f9e677e7083fc77ee0bef5b8244bbdced9b051ed764be31bd887504"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.4/floci-linux-arm64"
      sha256 "e7498073d3911eb576bef138a06ab28093244479f031dd63e16eabe412fe1911"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.4/floci-linux-amd64"
      sha256 "6eaba635f70f7efa04a1baca6ff06d991564dc0ad49f845c63bd8ba4364d7002"
    end
  end

  def install
    bin.install Dir["floci*"].first => "floci"
  end

  def caveats
    <<~EOS
      Set AWS_ENDPOINT_URL to point the AWS CLI at Floci:
        export AWS_ENDPOINT_URL=http://localhost:4566

      Quick start:
        floci start
        floci doctor
    EOS
  end

  test do
    system "#{bin}/floci", "version"
  end
end
