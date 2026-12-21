class Floci < Formula
  desc "Official CLI for the Floci local AWS emulator"
  homepage "https://floci.io"
  version "1.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.3/floci-darwin-arm64"
      sha256 "91b76198beaccce23599f380dff4d651924f78cf26fda8e8fd358f9479a14b7c"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.3/floci-darwin-amd64"
      sha256 "aaf7bbe18d1b6d00c6d347e6b37e65322777c62e819f4c6e47bde65af008e1f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.3/floci-linux-arm64"
      sha256 "773ae0ed66aa53f7fc1807316b8f13ee31aa0c2264eaeef166ba9709effc06c9"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.3/floci-linux-amd64"
      sha256 "27e5e96235e04393eef5f509cf36260f2c54a16b1e214bd1a1318e414d3af2c4"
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
