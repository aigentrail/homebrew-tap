class Gentrail < Formula
  desc "Inspect local coding agent sessions and flag failed tool calls and retry loops"
  homepage "https://github.com/aigentrail/gentrail-local"
  version "0.4.0"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-darwin-arm64.tar.gz"
      sha256 "1556fddcd62ef7d9d5e93e81f5d610d1d8e9861051e71689c7a0d1a52792f8ad"
    end
    on_intel do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-darwin-x86_64.tar.gz"
      sha256 "f241f90c81ad53333f17f1dc33a80f0b72927b594ce03cc0b8541ef48e7856e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-linux-aarch64.tar.gz"
      sha256 "cb21a27dbe67515a7b9fc4d9b9c254af41dd72b58f811e4387c7758fb6effe3c"
    end
    on_intel do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-linux-x86_64.tar.gz"
      sha256 "99c521b29d101304b51cd0b0fdab74bab29e23c1e7426ee117699d7480375d0d"
    end
  end

  def install
    bin.install "gentrail"
  end

  test do
    assert_equal "gentrail #{version}", shell_output("#{bin}/gentrail --version").strip
    assert_equal "[EMAIL]", pipe_output("#{bin}/gentrail redact -", "demo@example.com", 0).strip
  end
end
