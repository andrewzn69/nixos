{ config, ... }:

{
  services.i2pd = {
    enable = true;
    settings = {
      # pkg doesn't ship certs that signature check needs
      certsdir = "${config.services.i2pd.package.src}/contrib/certificates";
      reseed.verify = true;
      socksproxy.enabled = false;
    };
  };
}
