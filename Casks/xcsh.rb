cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.4.0"
  sha256 arm:   "a4dfd6e93247f2f821f18bb975c6a83bb7cc923739bc81a01663fa88605d5e1b",
         intel: "734050883898f65c40901e3b2ecabc100bbf9289d73bf407d80987324b13bef9"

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
