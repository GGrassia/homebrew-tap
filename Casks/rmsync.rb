cask "rmsync" do
  version "1.0.0"
  sha256 :no_check # the git revision below pins the exact source; git verifies the objects

  url "https://github.com/GGrassia/RMsync.git",
      using:    :git,
      revision: "aa88c480d3d19246b4e3ece1113fcce76427b6ac"
  name "RMsync"
  desc "Trasferisci file da e verso un reMarkable via USB"
  homepage "https://github.com/GGrassia/RMsync"

  depends_on formula: "go"
  depends_on :macos

  app "dist/RMsync.app"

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

  uninstall quit: "dev.rmsync.app"
end
