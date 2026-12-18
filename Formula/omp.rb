class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261218-030116-9c981a2/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.1/omp-darwin-arm64"
      sha256 "7aa89b610053a585e8b5771dd8c7df030a17fb1c121d2650b0fd76628f03f011"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261218-030116-9c981a2/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.1/omp-darwin-x64"
      sha256 "739e13ab8993269b491ade83dcd857b0233674ec9c9b11ca04b6dd0a9b432c69"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261218-030116-9c981a2/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.1/omp-linux-arm64"
      sha256 "f2d759f88b2772c9f6c3b6aff0497f7385de96ab06e56f713da9436a31a5cfd9"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261218-030116-9c981a2/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.1/omp-linux-x64"
      sha256 "b6e99a87cb1f772f01a340c24b2e67d778a10928d3ba28191b42ed1a1130ab00"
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
