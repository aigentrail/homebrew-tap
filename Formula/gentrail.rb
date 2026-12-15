class Gentrail < Formula
  desc "Inspect local coding agent sessions and flag failed tool calls and retry loops"
  homepage "https://github.com/aigentrail/gentrail-local"
  version "0.1.0"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-darwin-arm64.tar.gz"
      sha256 "1908ba346d638e2b67e0784b1a759fee85cdc83465ca5f2da27a078fd998ebb4"
    end
    on_intel do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-darwin-x86_64.tar.gz"
      sha256 "b44ce902b56bf0e6debdba9ef341f3ba4ac29b0cb6c46838249ff787e047747d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-linux-aarch64.tar.gz"
      sha256 "3f0f50dd73894e3eda6a1a8a0c154c648de37cc0634b53d6c0ee1460db7658a4"
    end
    on_intel do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-linux-x86_64.tar.gz"
      sha256 "364d3fcdd6ec96bdfd2ecde458a9b38ee9baa4c3e4ff5d1fb717b38ed002908f"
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
