# Homebrew formula for the command-line tool (SPEC §6.15.2 [cli-homebrew]).
# A template: cli-release.sh fills the @…@ fields from app.env and the
# release it built, and prints the result for the tap's Formula/ folder.
# Never edit a filled copy by hand; run the script again.
class Protos < Formula
  desc "Find the photos worth keeping, from the terminal"
  homepage "https://protos.photos"
  url "https://github.com/xochrisco/homebrew-protos/releases/download/v1.0/protos-1.0.tar.gz"
  sha256 "b61a38bdfe5c3e19dedc9aa415257c84f37bfb5276df8619bb10f098b2f234fe"

  # The app is Apple silicon only, so the tool is too.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "bin/protos"
    doc.install "ACKNOWLEDGEMENTS.md"
    man1.install Dir["man/man1/*.1"]
  end

  def caveats
    <<~EOS
      protos drives Protos through Apple events, so Protos itself must be
      installed from the Mac App Store. The first command asks
      once whether your terminal may control Protos.
    EOS
  end

  test do
    # Any real command would start the app; check the tool's signature.
    system "/usr/bin/codesign", "--verify", "--strict", bin/"protos"
  end
end
