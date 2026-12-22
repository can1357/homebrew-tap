class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261222-022134-c6884ae/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.9/omp-darwin-arm64"
      sha256 "7b297508471e12078e72c4abd7acf020f106075f8f2d3b28504a3d95a6211678"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261222-022134-c6884ae/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.9/omp-darwin-x64"
      sha256 "1fb6a65f6988077e77ad6d1d5a7f8c305cfca765182427ab4423ae82d5f6cf32"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261222-022134-c6884ae/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.9/omp-linux-arm64"
      sha256 "40f99ec25878ccbec94a0239f936a0150e2c608f3f57f81775a6554304769748"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261222-022134-c6884ae/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.9/omp-linux-x64"
      sha256 "9e7bc1217986edbf40c013fa89b41bced3b8befd427bace736d0aa74415108e9"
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
