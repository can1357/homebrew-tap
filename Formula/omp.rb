class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261207-055644-72d16a4/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.8/omp-darwin-arm64"
      sha256 "706f3b77302adad31dae1ea86581927aa5e8e89aae45bff6a0306b824d14960f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261207-055644-72d16a4/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.8/omp-darwin-x64"
      sha256 "589c8da41ad2fbb28c943522e66ef6d4c0de5ae57fb9a3fe3e91fe38d85ba391"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261207-055644-72d16a4/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.8/omp-linux-arm64"
      sha256 "d128c400158977a65a95f9de48f852ffd85e3d75ad96a3aa42c91acf4b3c0c7d"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261207-055644-72d16a4/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.8/omp-linux-x64"
      sha256 "b1e7f6ef160ff8db2795ea34086a4f147909baa7dc57752845edd3a5276b8631"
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
