{ ... }:

let
  proxyHost = "127.0.0.1";
  proxyPort = 4444;
in
{
  programs.zen-browser.profiles.i2p = {
    id = 1;
    settings = {
      # manual proxy
      "network.proxy.type" = 1;
      "network.proxy.http" = proxyHost;
      "network.proxy.http_port" = proxyPort;
      "network.proxy.ssl" = proxyHost;
      "network.proxy.ssl_port" = proxyPort;
      # keeps browser's own requests on proxy when it fails
      "network.proxy.allow_bypass" = false;

      # webrtc can bypass http proxy
      "media.peerconnection.enabled" = false;
      "privacy.resistFingerprinting" = true;
      "javascript.enabled" = false;

      # i2p nams open as sites instead of searches
      "keyword.enabled" = false;
      # most i2p sites don't have https
      "dom.security.https_first" = false;
    };
  };
}
