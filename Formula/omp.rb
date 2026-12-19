class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261219-045918-15fa4ca/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.3/omp-darwin-arm64"
      sha256 "50354d1121e3ee41b79b9144f11917e7449c6325a7b8aa614c7ee14a59365815"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261219-045918-15fa4ca/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.3/omp-darwin-x64"
      sha256 "c6fe06ecd904989a09a638dc5e57bb610f734afd41d2621039054e04ed65b95d"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261219-045918-15fa4ca/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.3/omp-linux-arm64"
      sha256 "a53796a10d6b9396958cbc1c94bac9a6b91153402a1e1cc38158d01743784d9f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261219-045918-15fa4ca/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.3/omp-linux-x64"
      sha256 "9496eb5cf7f6ebea6efb622eba11f492569fbbd7e44094770913f5262278c777"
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
