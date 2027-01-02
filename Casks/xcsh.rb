cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "36.0.3"
  sha256 arm:   "bbdb3c70e474f6a17a685c8141fd21345fac788e285469219e4ae2a70fc108df",
         intel: "2d2ece3d7e9f2a6e4c4a1950b9b733d5a1981b816ef8514e7de21bc9dc86c81c"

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
