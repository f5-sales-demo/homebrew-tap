cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.2.0"
  sha256 arm:   "4239da547ca4e3a233407901e9f507abb905b55062b5476090c9c65aecfb796e",
         intel: "8b54d406dd64174be8d3e2cb8dc9736148dd08dec3935579db9d779b45c0b8f0"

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
