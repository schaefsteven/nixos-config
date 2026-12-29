{ pkgs, ... }: 

{
  environment.systemPackages = with pkgs; [
    space-cadet-pinball
    kdePackages.kpat # card games
  ];
}
