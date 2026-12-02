class Openzl < Formula
  desc "Format-aware compressor from Meta (CLI zli), default codec of rawarch"
  homepage "https://github.com/facebook/openzl"
  # URL git: Homebrew scarica anche i submodule (zstd, lz4, xgboost), quindi la build non va in rete
  url "https://github.com/facebook/openzl.git",
      tag:      "v0.3.0",
      revision: "32246b48faee46807f84183dac4db479089f5445"
  head "https://github.com/facebook/openzl.git", branch: "dev"

  depends_on "cmake" => :build # xgboost (deps/xgboost) si compila con cmake

  def install
    # Stesso comando di rawarch/packaging/build.py: zli è collegato staticamente a zstd, lz4 e xgboost
    system "make", "zli"
    bin.install "zli"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zli --version 2>&1")

    # Andata e ritorno con gli stessi parametri usati da rawarch (profilo le-u16, livello 22)
    data = (0...65_536).map { |i| [(i * 7) % 4096].pack("S<") }.join
    (testpath/"in.bin").binwrite(data)
    system bin/"zli", "compress", "-p", "le-u16", "-l", "22", "-f", "in.bin", "-o", "in.zl"
    system bin/"zli", "decompress", "-f", "in.zl", "-o", "out.bin"
    assert_equal data, (testpath/"out.bin").binread
  end
end
