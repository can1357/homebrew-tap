class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261211-112400-a5f826f/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.0/omp-darwin-arm64"
      sha256 "e2db3221f66bdd5651dde165d12a9a3d966e20bf90e3dd090ed66c1ae4684023"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261211-112400-a5f826f/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.0/omp-darwin-x64"
      sha256 "f874fc8320d3c27ffd5f59519b7d583ad481f305dd2d1a97c7595c90968a8a4e"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261211-112400-a5f826f/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.0/omp-linux-arm64"
      sha256 "133f47568ac5cdaa4490f1b4b4a62766a11f94d8674902efa518efcf77cc0345"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261211-112400-a5f826f/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.5.0/omp-linux-x64"
      sha256 "121da09c31e57240efcad8d0de15bbd0f6274b8dc662eba7e37821d1f03424c9"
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
