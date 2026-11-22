{
  pkgs,
  ...
}:

{
  environment.systemPaackages = with pkgs; [
    librecad
    # need logic to pick gtk version if using gtk base desktop
    freecad-qt6
    libredwg
  ];

}
