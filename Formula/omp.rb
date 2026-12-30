class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261230-214951-a1f4b25/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.1/omp-darwin-arm64"
      sha256 "a4653c878286426d75613f17f7892c5012c99b59ff10eed4fb3712443b6a0a7f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261230-214951-a1f4b25/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.1/omp-darwin-x64"
      sha256 "bf664885052c0990e4ef745e8f2a754915c9f39a47ed46c7bff77cbc8f2b50b3"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261230-214951-a1f4b25/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.1/omp-linux-arm64"
      sha256 "6ad67c90cc729bf432d5d9242c2d217c026f56b1929c85dedddc5e66221ebb86"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261230-214951-a1f4b25/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.1/omp-linux-x64"
      sha256 "5a6c34dd6c44b823592db6e1d01814e6faa1350ca3789dbe800abf4ff6ea6e46"
    end
  end

  def install
    bin.install Dir["omp-*"].first => "omp"
    (bin/"omp").chmod 0555
    with_env(HOME: buildpath) do
      generate_completions_from_executable(bin/"omp", "completions", shells: [:bash, :zsh, :fish])
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omp --version")
  end
end
