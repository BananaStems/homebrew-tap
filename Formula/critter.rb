class Critter < Formula
  desc "Local AI coding agent that runs entirely on your own Mac"
  homepage "https://github.com/BananaStems/critter"
  url "https://raw.githubusercontent.com/BananaStems/critter/v1.0/scripts/critter"
  sha256 "93d6121c2acf96ac5abf2826e0419e11818f69a2b17c41055c1bef2b411452e0"

  depends_on arch: :arm64
  depends_on "hf"
  depends_on "llama.cpp"
  depends_on macos: :ventura
  depends_on "nmap"
  depends_on "node"
  depends_on "opencode"
  depends_on "tor"

  def install
    # Homebrew saves the download under the name of the tag, such as v1.0
    bin.install Dir["*"].first => "critter"
  end

  def caveats
    <<~EOS
      To set critter up, and to open it from then on, type:
        critter
      The first time, it downloads the AI model (about 31 GB) into ~/critter
      and puts an icon on your Desktop. Later versions arrive inside critter.
    EOS
  end

  test do
    (testpath/"critter/models/m").mkpath
    touch testpath/"critter/models/m/m-00002-of-00002.gguf"
    (testpath/"critter/scripts/launch").write <<~SH
      #!/bin/bash
      echo "opened $1"
    SH
    chmod 0755, testpath/"critter/scripts/launch"
    assert_equal "opened projects/demo\n", shell_output("#{bin}/critter projects/demo")
  end
end
