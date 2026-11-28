let
  systemdVersion = "262.2";
  releaseTag = "systemd-v262.2";
  baseUrl = "https://github.com/GustavoWidman/systemd-boot-assets/releases/download/${releaseTag}";
in {
  inherit systemdVersion releaseTag;
  bootstrap = false;

  assets = {
    bundle = {
      file = "systemd-boot-bundle.tar.gz";
      url = "${baseUrl}/systemd-boot-bundle.tar.gz";
      hash = "sha256-deK6533dh30byoo8w2Vu18AdiO5LqJkpYF/NjvEkXeQ=";
    };

    x64 = {
      file = "systemd-bootx64.efi";
      url = "${baseUrl}/systemd-bootx64.efi";
      hash = "sha256-CLzuwmae0wfEcWQtywP9NndHJPlQ4UCcDcWegCDEbpE=";
    };

    aa64 = {
      file = "systemd-bootaa64.efi";
      url = "${baseUrl}/systemd-bootaa64.efi";
      hash = "sha256-NYnEuFoS69r/yNRG3F51ELnBEHk2FHTLLApAop0iRnw=";
    };

    manifest = {
      file = "manifest.json";
      url = "${baseUrl}/manifest.json";
      hash = "sha256-VqIq4ogXgjHHcjTn9Wg0GJ2bUfChz/uOyaMtmYwDGxs=";
    };

    checksums = {
      file = "SHA256SUMS";
      url = "${baseUrl}/SHA256SUMS";
      hash = "sha256-9VZViix/bnrdbNiDYHI+Nj5Gxk7Mtqt9niEfx/xNx7w=";
    };
  };
}
