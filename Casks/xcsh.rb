cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.4.1"
  sha256 arm:   "25e8f7ce0c955b3ed2b89063b337306b57b7eb697f19c096f503677189f7ded9",
         intel: "73aba3efbc3d0154be9f0dcf6931bc26b40ab90462416fe948a2fefbdc6e2260"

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
