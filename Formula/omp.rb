class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261227-162004-104132a/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.15/omp-darwin-arm64"
      sha256 "248c61b5bb3945ded2bfaff37756dbcbd454532b5ccd2150d0c9248c5fe1a19f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261227-162004-104132a/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.15/omp-darwin-x64"
      sha256 "29d9432bb19aabbf037247552894248057bd0da875f2a98190a38832f34b17ce"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261227-162004-104132a/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.15/omp-linux-arm64"
      sha256 "e5138fbdd53e5c2a2111fe041ee80d3ab764aa31f79322c5c3f5caf97c2cc933"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261227-162004-104132a/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.15/omp-linux-x64"
      sha256 "22128f20eaf1b28b6970877548485120ce33061d40ef842622f4d532785d0b4e"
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
