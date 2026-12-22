cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.27.3"
  sha256 arm:   "1a2a8759707774f495da2dd62abd24bb5b4623bc1f170caa5550bcd2f7e53aa1",
         intel: "b5bee6baea9f5c54e5bf67b691b4a6bab47e568035aa70a7cf796269002f140f"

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
