class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261215-203217-3f8bb10/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.0/omp-darwin-arm64"
      sha256 "f392147ef836de1982375d83b3449bf394fcadef0f5b849c008e660e17aea6ab"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261215-203217-3f8bb10/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.0/omp-darwin-x64"
      sha256 "991ef3092f50100ccf9d70f42f01a52cd5f5b6f33e0cb5caf0b3a5451dabbe2a"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261215-203217-3f8bb10/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.0/omp-linux-arm64"
      sha256 "00f305e4c1f233ff96893ed0c2483a00caa2b73277da087e3d6284c4c9372435"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261215-203217-3f8bb10/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.7.0/omp-linux-x64"
      sha256 "105989583211dddb13a9c56c0e671f380e33f15ab7f7e4a04250e7eaa441a216"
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
