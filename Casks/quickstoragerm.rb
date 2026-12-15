cask "quickstoragerm" do
  version "1.1.0"
  sha256 :no_check # the git revision below pins the exact source; git verifies the objects

  url "https://github.com/GGrassia/QuickStorageRM.git",
      using:    :git,
      revision: "7c312482bcdce87dc4965d9585d606ba4d01bab9"
  name "QuickStorageRM"
  desc "Trasferisci file da e verso un reMarkable via USB"
  homepage "https://github.com/GGrassia/QuickStorageRM"

  depends_on formula: "go"
  depends_on :macos

  app "dist/QuickStorageRM.app"

  preflight_steps do
    run "/bin/bash",
        args:           [
          "packaging/build-homebrew.sh",
          "{{HOMEBREW_PREFIX}}/opt/go/bin/go",
        ],
        chdir:          ".",
        writable_paths: ["{{staged_path}}"],
        network_access: true
  end

  uninstall quit: "com.ggrassia.quickstoragerm"
end
