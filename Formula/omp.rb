class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261213-021933-f8e5b80/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.0/omp-darwin-arm64"
      sha256 "7766357b8afc38f3954371b4f873aad4cab09b85c441713bada035c3ad37e453"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261213-021933-f8e5b80/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.0/omp-darwin-x64"
      sha256 "02651abca8ca3d324f486889948958743f288903e3b4583b2097c65764d6d5d8"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261213-021933-f8e5b80/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.0/omp-linux-arm64"
      sha256 "dbb26b44da4a7ac87ce24fd83df46da4b735a43a9c873782c2fda9b29fb33172"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261213-021933-f8e5b80/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.6.0/omp-linux-x64"
      sha256 "7e2a5ce837f9924b7f7f3fbd5f74577fdccf08f97e42876d4481472e27c26d7c"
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
