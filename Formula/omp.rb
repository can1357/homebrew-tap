class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261223-163759-a3ee873/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.12/omp-darwin-arm64"
      sha256 "52a289612096f0f69e5cea2454a38d2b54a2950dbfa5776afc8ca36a1a8d833c"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261223-163759-a3ee873/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.12/omp-darwin-x64"
      sha256 "98c07d1fe501b331352ee2a3c771bed14038f6ae0f63cbdf04143d9d20f01127"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261223-163759-a3ee873/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.12/omp-linux-arm64"
      sha256 "94e73e23e5f2bf6d937ad208cbb5c377f99223c9557bfef2b5943287dde296c0"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261223-163759-a3ee873/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.12/omp-linux-x64"
      sha256 "061ec1c776ecea3e24ee8b790aee7ee4e1f5280d9a0bacb73bf34ba3e3bb6892"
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
