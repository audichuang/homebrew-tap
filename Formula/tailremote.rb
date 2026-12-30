class Tailremote < Formula
  desc "Native Wayland remote desktop host over Tailscale"
  homepage "https://tailremote.com"
  url "https://github.com/LewisOrton/tailremote/releases/download/v2.5.1/tailremote_2.5.1_amd64.deb"
  sha256 "3871de4dea3298e91add0e17f57a0635723a5a5f4e811bd1fe73d32c5af3fec8"
  license "AGPL-3.0-only"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    system "/usr/bin/dpkg-deb", "-x", Dir["*.deb"].first, "deb"
    # The binary only looks for its web assets in /usr/share, so pass the path.
    inreplace "deb/usr/lib/systemd/user/tailremote-host.service",
              "/usr/bin/tailremote up",
              "#{opt_bin}/tailremote up --web-dir #{opt_share}/tailremote/web"
    inreplace "deb/usr/share/applications/tailremote.desktop", "/usr/bin/", "#{opt_bin}/"
    # Upstream links the icon to an absolute /usr/share path.
    ln_sf opt_share/"tailremote/web/icon.svg", "deb/usr/share/icons/hicolor/scalable/apps/tailremote.svg"
    prefix.install Dir["deb/usr/*"]
  end

  def caveats
    <<~EOS
      Uses the system libraries (Ubuntu 24.04+): libei1 libpipewire-0.3-0t64 libssl3t64.
      Start it now and at every graphical login:
        systemctl --user enable --now #{opt_lib}/systemd/user/tailremote-host.service
      After an upgrade:
        systemctl --user restart tailremote-host
      Update with brew, not `tailremote update` (that installs the .deb).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tailremote --version")
  end
end
