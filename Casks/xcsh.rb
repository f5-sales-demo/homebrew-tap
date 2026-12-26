cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.5.0"
  sha256 arm:   "e0d3a330df049e1e73b240dc78a527dfe87f9c08b02c24814e74398d8d5ff35c",
         intel: "caea0be8e3eee0e36d615062e9b7ec8707db04a03941dab39d19cccddf013fa4"

  url "https://github.com/f5-sales-demo/xcsh/releases/download/v#{version}/xcsh-darwin-#{arch}.dmg"
  name "xcsh"
  desc "AI coding agent for the terminal"
  homepage "https://github.com/f5-sales-demo/xcsh"

  executable_path = "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}"

  binary executable_path, target: "xcsh"

  postflight_steps do
    run executable_path, args: ["chrome", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
    run executable_path, args: ["office", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
  end
end
