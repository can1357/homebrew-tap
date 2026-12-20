class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261220-034856-d2bc257/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.6/omp-darwin-arm64"
      sha256 "de4fa2003e334dcf82eaef09349a62117fb0d822e4d280b785dfa7560f52e26f"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261220-034856-d2bc257/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.6/omp-darwin-x64"
      sha256 "cd9315fb929cfd2028ce9e1538c92184465e6e3fe5ab3b2b8e8ea944f9bc658e"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261220-034856-d2bc257/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.6/omp-linux-arm64"
      sha256 "f10129bb10f23627e532d045ea83163c5e6d02ed6d9c2579377f43488cc2f1db"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261220-034856-d2bc257/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.6/omp-linux-x64"
      sha256 "db61442cb892ff15771242432255121a56adc16f8204dbe0f4fd8dc042e36d14"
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
