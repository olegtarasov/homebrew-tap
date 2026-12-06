class YabaiNg < Formula
  desc "Personal fork of yabai with managed spaces"
  homepage "https://github.com/olegtarasov/yabai-ng"
  url "https://github.com/olegtarasov/yabai-ng/releases/download/v27.3.2/yabai-ng-v27.3.2.tar.gz"
  sha256 "4ab3b4e24a54054dbe46374feafdacde5ae306db937fa9e69cb640af5f37977a"
  head "https://github.com/olegtarasov/yabai-ng.git", branch: "master"

  depends_on :macos => :big_sur

  def install
    if build.head?
      system "make", "-j1", "install"
      system "codesign", "-fs", "-", "#{buildpath}/bin/yabai"
      bin.install "#{buildpath}/bin/yabai"
      (pkgshare/"examples").install "#{buildpath}/examples/yabairc"
      (pkgshare/"examples").install "#{buildpath}/examples/skhdrc"
      man1.install "#{buildpath}/doc/yabai.1"
    else
      bin.install "bin/yabai"
      (pkgshare/"examples").install "examples/yabairc"
      (pkgshare/"examples").install "examples/skhdrc"
      man1.install "doc/yabai.1"
    end
  end

  def caveats; <<~EOS
    Copy the example configuration into your home directory:
      cp #{opt_pkgshare}/examples/yabairc ~/.yabairc
      cp #{opt_pkgshare}/examples/skhdrc ~/.skhdrc

    If you want yabai to be managed by launchd (start automatically upon login):
      yabai --start-service

    For app icons in the built-in indicator bar, install the font:
      brew install --cask font-sketchybar-app-font

    When running as a launchd service logs will be found in:
      /tmp/yabai_<user>.[out|err].log

    If you are using the scripting-addition; remember to update your sudoers file:
      sudo visudo -f /private/etc/sudoers.d/yabai

    Build the configuration row by running:
      echo "$(whoami) ALL=(root) NOPASSWD: sha256:$(shasum -a 256 $(\which yabai) | cut -d " " -f 1) $(\which yabai) --load-sa"

    README: https://github.com/olegtarasov/yabai-ng#installation-and-configuration
    EOS
  end

  test do
    assert_match "yabai-v#{version}", shell_output("#{bin}/yabai --version")
  end
end
