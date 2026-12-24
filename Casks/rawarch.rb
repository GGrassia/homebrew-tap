cask "rawarch" do
  version "1.3.1"
  sha256 :no_check # the git revision below pins the exact source; git verifies the objects

  url "https://github.com/GGrassia/rawarch.git",
      using: :git,
      revision: "977faa56738f8dc3afa1ff3cc5e070a6f7a3552c"
  name "Rawarch"
  desc "Compact archiving of camera RAW (restore to DNG) and TIFF files (lossless)"
  homepage "https://github.com/GGrassia/rawarch"

  depends_on formula: "python@3.12"
  depends_on formula: "expat"
  depends_on formula: "ggrassia/tap/licmt"
  depends_on formula: "ggrassia/tap/openzl"

  app "dist/Rawarch.app"

  preflight_steps do
    run "/bin/bash",
        args: [
          "packaging/build-homebrew.sh",
          "{{HOMEBREW_PREFIX}}/opt/python@3.12/bin/python3.12",
          "{{HOMEBREW_PREFIX}}/opt/licmt/bin/licmt",
          "{{HOMEBREW_PREFIX}}/opt/openzl/bin/zli",
          "{{HOMEBREW_PREFIX}}/opt/expat/lib",
        ],
        chdir: ".",
        writable_paths: ["{{staged_path}}"],
        network_access: true
  end

  uninstall quit: "com.ggrassia.rawarch"
end
