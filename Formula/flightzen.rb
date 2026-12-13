class Flightzen < Formula
  desc "Spacecraft packet dictionaries as code: lint, decode, diff and explain CCSDS packets"
  homepage "https://github.com/kaalZ-aerospace/flightzen"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.1/flightzen-aarch64-apple-darwin.tar.gz"
      sha256 "9f6229fb8b7b49280ad772236cd655cda269feebf3007c5c91b9100db75c9ebb"
    end
    on_intel do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.1/flightzen-x86_64-apple-darwin.tar.gz"
      sha256 "d64847a85e41de068fceb9e01c1c47c340cf8e1ca40e80ddb8571871987b8957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.1/flightzen-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2efbbfb72ab70a0f3678dbfd8405ba59fd7abff71f431db81bcd9a0509cfa15"
    end
    on_intel do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.1/flightzen-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e185ba40cc043c97734a2821bcf70f31379b98d798c704c2be59cf974f14c67"
    end
  end

  def install
    bin.install "flightzen"
    bash_completion.install "flightzen.bash" => "flightzen"
    zsh_completion.install "_flightzen"
    fish_completion.install "flightzen.fish"
    pwsh_completion.install "flightzen.ps1"
    man1.install "flightzen.1" if File.exist?("flightzen.1")
    prefix.install "LICENSE", "README.md"
  end

  test do
    assert_match "flightzen", shell_output("#{bin}/flightzen --version")
    (testpath/"t.flightzen").write <<~EOS
      [mission]
      name = "T"
      version = "0.1.0"
      endianness = "big"

      [[packet]]
      name = "HK"
      apid = 0x200
      secondary_header = "none"

        [[packet.field]]
        name = "mode"
        offset_bits = 0
        type = "u8"
    EOS
    assert_match "0 error", shell_output("#{bin}/flightzen lint #{testpath}/t.flightzen")
  end
end
