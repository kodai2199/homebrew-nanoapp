# Homebrew formula for NanoApp. scripts/package_manifests.py fills in the version, url and sha256;
# the release job pushes the result to kodai2199/homebrew-nanoapp (Formula/nanoapp.rb).
class Nanoapp < Formula
  desc "Desktop app for lab work: instruments, experiments and analyses as plugins"
  homepage "https://github.com/kodai2199/nanoapp"
  url "https://github.com/kodai2199/nanoapp/releases/download/v0.1.0/NanoApp-0.1.0-macos-arm64-brew.zip"
  version "0.1.0"
  sha256 "8efd20a44ee044d466b6913ed04d6e9556fbb9de8871190d08c8d87c32f358b3"
  license "GPL-3.0-or-later"

  # The zip carries its own Python, Qt and plugin environments; only Apple silicon is built.
  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    # The launcher finds its own folder through symlinks.
    bin.install_symlink libexec/"NanoApp.command" => "nanoapp"
  end

  def caveats
    <<~EOS
      Run this once to put NanoApp in ~/Applications and Launchpad:
        nanoapp --shortcuts
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nanoapp --version")
  end
end
