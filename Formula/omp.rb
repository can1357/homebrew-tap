class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261206-130802-e8c0917/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.6/omp-darwin-arm64"
      sha256 "623ccaa5b1df8093ba5838a39930ac5dfb1b37913b1e68eb22d51c82235edf61"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261206-130802-e8c0917/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.6/omp-darwin-x64"
      sha256 "a45148f72e1e2ca5ff83b6fd6fbdd69307eb571c460e5c1cb7e80ce6b28a8b49"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261206-130802-e8c0917/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.6/omp-linux-arm64"
      sha256 "cef0d72b5883b8753777cfc71ead0010dd94b1211281e8ffc733974cfaa34cf4"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261206-130802-e8c0917/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.6/omp-linux-x64"
      sha256 "b3fa9e0b98a9471da58d82e08aada619e8a3f377c8403b40c9498bf3f6a87043"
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
