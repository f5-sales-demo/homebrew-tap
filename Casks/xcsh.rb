cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "27.3.1"
  sha256 arm:   "e71af2ddd29fc727dbe3bfd1371b9fa42ea6f0e51fc55682e9b481a5c939bb00",
         intel: "137efa1de62c42de2206301555cebac684249663757d48f9166dfa4ecd2a8df0"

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
