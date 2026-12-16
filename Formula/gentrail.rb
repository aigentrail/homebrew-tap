class Gentrail < Formula
  desc "Inspect local coding agent sessions and flag failed tool calls and retry loops"
  homepage "https://github.com/aigentrail/gentrail-local"
  version "0.2.0"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-darwin-arm64.tar.gz"
      sha256 "3a714fbbcf35250339b5b1692524e74f97af923eee024592b7ccb1153bac53f9"
    end
    on_intel do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-darwin-x86_64.tar.gz"
      sha256 "2baecf4d05164c8eba5db239862de69243c51df01786a60a43fab4dbc0a826e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-linux-aarch64.tar.gz"
      sha256 "661e09f648af99809e648dc4aa00cb6db003f8b89fb6565208572601a2629556"
    end
    on_intel do
      url "https://github.com/aigentrail/gentrail-local/releases/download/v#{version}/gentrail-linux-x86_64.tar.gz"
      sha256 "820a450d002a530e7f378cf5d98dcd29bf61b655943ee759ccfa474db2259052"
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
