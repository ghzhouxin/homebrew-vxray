class Vxray < Formula
  desc "Local Xray manager with bundled web UI"
  homepage "https://github.com/ghzhouxin/vxray"
  version "0.3.7"
  license "MIT"
  depends_on "xray"

  on_macos do
    on_arm do
      url "https://github.com/ghzhouxin/vxray/releases/download/v0.3.7/vxray-darwin-arm64.tar.gz"
      sha256 "54c55c2aab1990db023d1a687b5eb8988c5aed059a4d02f4525227e0d51e5fe3"
    end
  end

  def install
    bin.install "vxray"
  end

  service do
    run [opt_bin/"vxray"]
    environment_variables(
      VXRAY_HOME: "#{Dir.home}/.vxray",
      PATH: "#{Dir.home}/.local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin",
    )
    keep_alive true
    working_dir Dir.home
  end

  test do
    assert_predicate bin/"vxray", :exist?
  end
end
