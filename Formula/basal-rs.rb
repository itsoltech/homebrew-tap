# Homebrew formula of basal-rs (tap itsoltech/homebrew-tap, Formula/basal-rs.rb), rendered by
# .github/workflows/release.yml from tools/release/basal-rs.rb.in (version and checksum of the release package).
class BasalRs < Formula
  desc "Rust runtime of the Basal decision models (TypeSafe System One API, Metal)"
  homepage "https://github.com/itsoltech/basal-rs"
  url "https://github.com/itsoltech/basal-rs/releases/download/v0.1.14/basal-0.1.14-aarch64-apple-darwin.tar.gz"
  sha256 "5b7f1c64dea0abf919e08787d4f8d5fc2a2aa69776ddb47e1e2875dfb04bdbcf"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/basal"
    prefix.install "LICENSE", "NOTICE"
  end

  def caveats
    <<~EOS
      Check the machine and start the server (basal-1.5-4.5B is downloaded at the first start):
        basal doctor
        basal serve                  # or: basal serve --model mini|4.5B|max|owner/name@revision
      As a background service:
        brew services start basal-rs
      The service reads #{etc}/basal/basal-serve.yml when it exists:
        cd #{etc}/basal && basal init --model mini
    EOS
  end

  def post_install
    (etc/"basal").mkpath
  end

  service do
    run [opt_bin/"basal", "serve"]
    working_dir etc/"basal"
    keep_alive true
    log_path var/"log/basal.log"
    error_log_path var/"log/basal.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/basal --version")
  end
end
