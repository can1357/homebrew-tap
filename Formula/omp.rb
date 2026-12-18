class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261218-064414-e3b9534/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.2/omp-darwin-arm64"
      sha256 "61591508ef698dbf9c6c1a88873187a98c7ad61d0874bab2812cdb2e7ca4e943"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261218-064414-e3b9534/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.2/omp-darwin-x64"
      sha256 "6722849b9e02bb5928228b3370ef34bcddd448fa9818b804b3ccb0ad5b58d23a"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261218-064414-e3b9534/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.2/omp-linux-arm64"
      sha256 "72fb23721a093fe9c80c99f75348f9e1360866f940bc12b8286a6671dfdd1422"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261218-064414-e3b9534/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.2/omp-linux-x64"
      sha256 "785fbbe9463831d1e5848def84c1f14d5170698347b7f0bb68900c063fcb3c19"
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
