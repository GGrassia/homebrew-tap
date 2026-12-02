class Rawarch < Formula
  desc "Compact archiving of camera RAW (restore to DNG) and TIFF files (lossless)"
  homepage "https://github.com/GGrassia/rawarch"
  # URL git (non tarball): funziona anche finché il repo è privato, con le credenziali git dell'utente
  url "https://github.com/GGrassia/rawarch.git",
      tag:      "v1.2.0",
      revision: "aab32a1f9d4c7619716261d95b38b0342cac08bf"
  head "https://github.com/GGrassia/rawarch.git", branch: "main"

  depends_on "ggrassia/tap/licmt"
  depends_on "ggrassia/tap/openzl" # zli: codec predefinito da rawarch 1.1.0, unico per i TIFF dalla 1.2.0
  depends_on "python@3.13"

  def install
    # Virtualenv privato in libexec, con le wheel arm64 già pronte da PyPI (rawpy include LibRaw, imagecodecs i
    # decodificatori dei TIFF compressi).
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
      rawarch trova licmt e zli nel PATH (#{Formula["ggrassia/tap/licmt"].opt_bin}/licmt,
      #{Formula["ggrassia/tap/openzl"].opt_bin}/zli).
      Prima di affidarti a questo Mac, ripristina qui un archivio creato su un'altra macchina.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rawarch --version")
    system libexec/"bin/python", "-c", "import rawpy, numpy, tifffile, imagecodecs, PIL, send2trash, rawarch_vendor.pidng"
  end
end
