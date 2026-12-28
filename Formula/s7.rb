class S7 < Formula
  desc "Read, write and simulate SIMATIC S7 CPUs"
  homepage "https://github.com/monindo/s7comm-cli"
  url "https://maven.monindo.com/com/monindo/protocol/s7comm-cli/0.2.1/bin/s7comm-cli/s7comm-cli-0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "6d034154b0c332f17c2a937564ae0a2b7e390afb10b1f754e30527d568db2dc1"
  # s7comm-cli: AGPL-3.0-only. The Java runtime in the archive (OpenJDK): GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]

  depends_on arch: :arm64
  depends_on :macos

  # Without it, Homebrew rewrites the names in the Java libraries and breaks the signature of the app.
  preserve_rpath

  def install
    libexec.install "s7.app"
    prefix.install "licenses"
    bin.write_exec_script libexec/"s7.app/Contents/MacOS/s7"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/s7 version")
  end
end
