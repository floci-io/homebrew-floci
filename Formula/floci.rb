class Floci < Formula
  desc "Official CLI for the Floci local AWS emulator"
  homepage "https://floci.io"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.1/floci-darwin-arm64"
      sha256 "d1e481a6f251e399d715662c127051fed47f419de206d78273173cb6b29df5b8"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.1/floci-darwin-amd64"
      sha256 "c7eda859e6fe47a42133eec46a044119d1e05a8132e57c1d0f48a5fd3048d11e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.1/floci-linux-arm64"
      sha256 "f1dbb7debbb701f0df62fdb6419f58170c9b21dde5c8d449b5ba2ca5d3a46ac2"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.1/floci-linux-amd64"
      sha256 "b85f33dfcf9dc186772c5e64aa95d00158b17a6f6616f51a4ee0dc63bc6d19bd"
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
