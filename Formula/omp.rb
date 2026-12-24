class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261224-042435-93dc247/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.13/omp-darwin-arm64"
      sha256 "8dfd0cd24d568823218873d1f7ddc5b27f1b26c3484face2d0dbd36efca4d516"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261224-042435-93dc247/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.13/omp-darwin-x64"
      sha256 "b61d0024b0ea1c9686e1bf0cee19508e84433bd5b36ff59acc187c0e0dc4ff04"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261224-042435-93dc247/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.13/omp-linux-arm64"
      sha256 "72e2f1854bd679c918599066ff77b9e371a3c25cd132caa1e2dc827ad9777aff"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261224-042435-93dc247/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.13/omp-linux-x64"
      sha256 "ad929d0d9b48109b1ccedddc5dc5bf0b8def1811a99dd7424957d7225ec90065"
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
