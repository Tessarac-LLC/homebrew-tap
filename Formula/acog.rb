# Written by the acog-cli release workflow for v0.1.0; do not edit by hand.
class Acog < Formula
  desc "Keyless credential helper and local proxy for the ACOG gateway"
  homepage "https://github.com/Tessarac-LLC/acog-cli"
  url "https://github.com/Tessarac-LLC/acog-cli/releases/download/v0.1.0/acog_0.1.0_source.tar.gz"
  sha256 "3d20cf7b0388b5e76a857a8e6bed844d1664ba6aeef47fe677e057b81faa56e0"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    # The same build as the release binaries (.goreleaser.yaml).
    ENV["CGO_ENABLED"] = "0"
    ENV["GOWORK"] = "off"
    pkg = "github.com/Tessarac-LLC/acog-cli/internal/cli"
    # std_go_args adds -trimpath and -s -w.
    ldflags = %W[
      -X #{pkg}.Version=#{version}
      -X #{pkg}.Commit=5db8f862e0fd142031c769640f3d2a3623184ba7
      -X #{pkg}.Date=2026-12-28T22:27:15Z
    ]
    system "go", "build", *std_go_args(ldflags:), "./cmd/acog"
  end

  test do
    assert_equal "acog #{version} (commit 5db8f862e0fd142031c769640f3d2a3623184ba7, built 2026-12-28T22:27:15Z)",
                 shell_output("#{bin}/acog --version").strip
    assert_match "acog login", shell_output("#{bin}/acog login --help")
  end
end
