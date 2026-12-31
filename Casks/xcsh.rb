cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.1.1"
  sha256 arm:   "66de6df23c75c5b0ed049c7794617fcd406b0e0fd489a26754300a15b079ce0f",
         intel: "d214be8ce3e075145c3671d6bdd76018b7c6ed05346a3f9ebaee2fd4bb31e7e7"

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
