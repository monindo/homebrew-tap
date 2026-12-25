class Bacnet < Formula
  desc "Discover, read, write and simulate BACnet devices"
  homepage "https://github.com/monindo/bacnet-cli"
  url "https://maven.monindo.com/com/monindo/protocol/bacnet-cli/0.2.0/bin/bacnet-cli/bacnet-cli-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "6a2dd4b2c82b213b416db0413c13c63a842fcbd26ace474213050c33feb0b7b9"
  # bacnet-cli: AGPL-3.0-only. The Java runtime in the archive (OpenJDK): GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]

  depends_on arch: :arm64
  depends_on :macos

  # Without it, Homebrew rewrites the names in the Java libraries and breaks the signature of the app.
  preserve_rpath

  def install
    libexec.install "bacnet.app"
    prefix.install "licenses"
    bin.write_exec_script libexec/"bacnet.app/Contents/MacOS/bacnet"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/bacnet version")
  end
end
