let
  systemdVersion = "262";
  releaseTag = "systemd-v262";
  baseUrl = "https://github.com/GustavoWidman/systemd-boot-assets/releases/download/${releaseTag}";
in {
  inherit systemdVersion releaseTag;
  bootstrap = false;

  assets = {
    bundle = {
      file = "systemd-boot-bundle.tar.gz";
      url = "${baseUrl}/systemd-boot-bundle.tar.gz";
      hash = "sha256-iVQwznRPd3mb5OUUfq8vIve7oZjhYttdrKzYdeSVQrs=";
    };

    x64 = {
      file = "systemd-bootx64.efi";
      url = "${baseUrl}/systemd-bootx64.efi";
      hash = "sha256-EbtnaDZs82CK2ePXbQRA7/1k0qQ9c4RY1jGKmeYBqoc=";
    };

    aa64 = {
      file = "systemd-bootaa64.efi";
      url = "${baseUrl}/systemd-bootaa64.efi";
      hash = "sha256-dqW7ogMi1JKfNcYIGZ8h+AMXrgBoBTFcohU4LN70x1s=";
    };

    manifest = {
      file = "manifest.json";
      url = "${baseUrl}/manifest.json";
      hash = "sha256-bKa2AM/TwAJYnc19ElZxOSLSVa/9YnzpZfCJXYwLwU4=";
    };

    checksums = {
      file = "SHA256SUMS";
      url = "${baseUrl}/SHA256SUMS";
      hash = "sha256-IJivrqdb1LmxvLGSX0e+B14eJEl1qXL85m5eWQfNUlw=";
    };
  };
}
