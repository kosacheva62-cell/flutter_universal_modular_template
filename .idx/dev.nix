# To learn more about how to use Nix to configure your environment
# see: https://firebase.google.com/docs/studio/customize-workspace
{ pkgs, ... }: {
  channel = "stable-24.05";

  packages = [
    pkgs.flutter
  ];

  env = {};
  
  idx = {
    extensions = [
      "Dart-Code.dart-code"
      "Dart-Code.flutter"
    ];

    previews = {
      enable = true;
    };

    workspace = {
      onCreate = {
        flutter-get = "flutter pub get 2>/dev/null || true";
      };
    };
  };
}