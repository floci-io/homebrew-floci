class Floci < Formula
  desc "Official CLI for the Floci local AWS emulator"
  homepage "https://floci.io"
  version "1.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.2/floci-darwin-arm64"
      sha256 "6d53685796b7f6d4c8b7624d4c2c25e8e861f57ca27655f6aed61ea69a449837"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.2/floci-darwin-amd64"
      sha256 "c71e59e3e2fed5225d372affc9408ee15ba5f7b50384c07a3d104b7d304de21a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.2/floci-linux-arm64"
      sha256 "a55f48e4cbe9df8710ffd590f0f5dbb3fb9d4cceaa219ae8d7a2d99e96bb0467"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.2/floci-linux-amd64"
      sha256 "9bf6b640d6b7132cc6fb085e801d7b55ad8d06b24dd1c052ba688cdf4652d2cc"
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
