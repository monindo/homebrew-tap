class S7 < Formula
  desc "Read, write and simulate SIMATIC S7 CPUs"
  homepage "https://github.com/monindo/s7comm-cli"
  url "https://maven.monindo.com/com/monindo/protocol/s7comm-cli/0.2.1/bin/s7comm-cli/s7comm-cli-0.2.1-macos-arm64-native.tar.gz"
  sha256 "93695e8e58c9e373e1aecdbd50b740878c46168e8a584b5dfb384e94d6053034"
  # s7comm-cli: AGPL-3.0-only. The parts of GraalVM and OpenJDK in the program: GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]
  revision 1

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "s7"
    prefix.install "licenses"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/s7 version")
  end
end
