class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261221-204301-7c8a13c/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.7/omp-darwin-arm64"
      sha256 "de0b050e2df83f9d9243a9939d329b1d3116cea9f9283085cc5dcf3ec9324fc8"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261221-204301-7c8a13c/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.7/omp-darwin-x64"
      sha256 "d10538224042b03dd1c679ae6d3b6185da746faa171ba7ac240c6083d4b6073c"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261221-204301-7c8a13c/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.7/omp-linux-arm64"
      sha256 "e0b507f7c99239a27a2652021dd26c21bfac8c95f9fc9e7a727b7bf3bb076bf3"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261221-204301-7c8a13c/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.7/omp-linux-x64"
      sha256 "b3b80e8b7a4fea4224c5864d4d5742d175998b27aa544a38a8be996fd1c5ae2d"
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
