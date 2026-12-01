class Licmt < Formula
  desc "Lossless compressor for camera sensor data (Bayer mosaics)"
  homepage "https://github.com/GGrassia/licmt"
  # URL git (non tarball): funziona anche finché il repo è privato, con le credenziali git dell'utente
  url "https://github.com/GGrassia/licmt.git",
      tag:      "v1.1.0",
      revision: "8c94831dec88c150052c8499db1460446504f7d5"
  head "https://github.com/GGrassia/licmt.git", branch: "main"

  depends_on "python@3.13" => [:build, :test]

  def install
    # I flag del Makefile (-ffp-contract=off ecc.) sono obbligatori: non passare CFLAGS
    system "make", "licmt"

    # Test di riproducibilità e vettori di conformità: se falliscono la build NON va installata
    python = Formula["python@3.13"].opt_bin/"python3.13"
    ENV["LICMT"] = buildpath/"licmt"
    system python, "tests/selftest.py"
    system python, "tests/run_vectors.py"

    bin.install "licmt"
    pkgshare.install "tests"
    doc.install "README.md", "CHANGELOG.md", "docs"
  end

  test do
    assert_match "bitstream LICT", shell_output("#{bin}/licmt --version")
    ENV["LICMT"] = bin/"licmt"
    system Formula["python@3.13"].opt_bin/"python3.13", pkgshare/"tests/run_vectors.py"
  end
end
