class Floci < Formula
  desc "Official CLI for the Floci local AWS emulator"
  homepage "https://floci.io"
  version "1.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.5/floci-darwin-arm64"
      sha256 "094a75144bf732a62fce810aeff9e61b8628973acd93e9ff5a7b7fd7a9ab9544"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.5/floci-darwin-amd64"
      sha256 "7a90f5e080905217b19bedcbac1e10dbe1c4e3cacd13e2f8e08a63a186e5c86a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.5/floci-linux-arm64"
      sha256 "ef7c6813d2513268a0016b316a4fea024b2bb975c1dde84877f2ae40c4274b2f"
    end
    on_intel do
      url "https://github.com/floci-io/floci-cli/releases/download/1.1.5/floci-linux-amd64"
      sha256 "4b1fc5e019a1c45a0fcb69482a5c7684bbc4e594bb4dac4d0fdb206f78358407"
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
