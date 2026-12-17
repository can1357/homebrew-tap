class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261217-235739-2fdb997/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.0/omp-darwin-arm64"
      sha256 "4e054290ea5d86f9e06d420de9e148129852032407f81ae6be73c44fbb811a8a"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261217-235739-2fdb997/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.0/omp-darwin-x64"
      sha256 "aaf52e7d5ce40fe5d538eceb910c8ee490ce009e7668d4bc5b28dbfce5499824"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261217-235739-2fdb997/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.0/omp-linux-arm64"
      sha256 "3f64943cdd7b78670e160f9e5fcfc7552eed8500bc4575879fd658d212cee1be"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261217-235739-2fdb997/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.0/omp-linux-x64"
      sha256 "202ea9bf9120e897755d125a5082f43dc6a6843af80dc6f82bbaff201611ab41"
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
