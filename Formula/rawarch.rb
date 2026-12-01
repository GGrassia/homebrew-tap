class Rawarch < Formula
  desc "Compact archiving of camera RAW files (CR3, ARW, DNG, ...) with restore to DNG"
  homepage "https://github.com/GGrassia/rawarch"
  # URL git (non tarball): funziona anche finché il repo è privato, con le credenziali git dell'utente
  url "https://github.com/GGrassia/rawarch.git",
      tag:      "v1.0.0",
      revision: "8839c9ef82e3e5ee56dcb151b0337cf057a71492"
  head "https://github.com/GGrassia/rawarch.git", branch: "main"

  depends_on "ggrassia/tap/licmt"
  depends_on "python@3.13"

  def install
    # Virtualenv privato in libexec, con le wheel arm64 già pronte da PyPI (rawpy include LibRaw).
    # Non è lo stile di homebrew-core (che compila tutto da sorgente), ma per un tap personale va bene.
    python = Formula["python@3.13"].opt_bin/"python3.13"
    system python, "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", "--upgrade", "pip"
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/rawarch"
    doc.install "README.md", "CHANGELOG.md", "docs"
  end

  def caveats
    <<~EOS
      rawarch trova licmt nel PATH (#{Formula["ggrassia/tap/licmt"].opt_bin}/licmt).
      Prima di affidarti a questo Mac, ripristina qui un archivio creato su un'altra macchina.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rawarch --version")
    system libexec/"bin/python", "-c", "import rawpy, numpy, tifffile, pidng"
  end
end
