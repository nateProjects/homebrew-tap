class MacDwarf < Formula
  desc "Dwarf Fortress in the browser on Apple Silicon, via Apple's container CLI"
  homepage "https://github.com/nateProjects/mac-dwarf"
  url "https://github.com/nateProjects/mac-dwarf/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "15c37eb996005f2becc18419a982f9007682a26b159daa012d502420243ce670"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on "container"

  def install
    libexec.install "docker", "scripts"
    # run-local.sh builds from the repo root: it needs docker/ and the ignore file.
    libexec.install ".dockerignore"
    bin.install_symlink libexec/"scripts/mac-dwarf"
  end

  def caveats
    <<~EOS
      Start with:  mac-dwarf start   (first run builds the image; takes several minutes)
      Stop with:   mac-dwarf stop
      Saves live in ~/Library/Application Support/mac-dwarf
      Dwarf Fortress is downloaded from Bay 12 Games at build time.
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/mac-dwarf 2>&1", 2)
  end
end
