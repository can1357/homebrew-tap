class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261204-190745-a9fcb2a/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.4/omp-darwin-arm64"
      sha256 "6a1e00c7cfc55019e4dd064ce34e13743f3425d16dba672d035441e683571e5b"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261204-190745-a9fcb2a/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.4/omp-darwin-x64"
      sha256 "97117f07850757b26690e6dfe726a74a89eae9dfeae787fe085d12764609d1e3"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261204-190745-a9fcb2a/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.4/omp-linux-arm64"
      sha256 "b203832b7a232d50148c4e7b070fb897a09156f1bc9a13111525491c90c59ef6"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261204-190745-a9fcb2a/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.4.4/omp-linux-x64"
      sha256 "4dd0a99606debdb0cc3bf374583ef687216cf977837d06c6d3cc998ce550f9f6"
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
