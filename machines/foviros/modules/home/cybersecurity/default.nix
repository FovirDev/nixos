{ pkgs, ... }: {
  home.packages = with pkgs; [
    ghidra
    hashcat
    metasploit
    nmap
    recon-ng
    sqlmap
    unstable.autopsy
    unstable.sleuthkit
    zap
  ];
}
