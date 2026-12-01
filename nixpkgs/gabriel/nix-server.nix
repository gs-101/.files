{
  imports = [
    ./default.nix
    ./options/zramSwap.nix
    ./options/services/any2nix.nix
    ./options/services/4get.nix
    ./options/services/anki-sync-server.nix
    ./options/services/atuin.nix
    ./options/services/blocky.nix
    ./options/services/btrbk.nix
    ./options/services/cloudflared.nix
    ./options/services/forgejo.nix
    ./options/services/forgejo-runner.nix
    ./options/services/grimmory.nix
    ./options/services/karakeep.nix
    ./options/services/miniflux.nix
    ./options/services/mysql-backup.nix
    ./options/services/postgresql-backup.nix
    ./options/services/shelfmark.nix
    ./options/services/silverbullet.nix
    ./options/services/vaultwarden.nix
    ./options/services/zipline.nix
  ];
  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      authorizedKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDOdceujA3tBt2vYoZE5py6f+98ZIeUdIVVj4XRwoNEO"
        "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAL8M4ldxozJQssJ6DbiQT+cFvhKiyStAuSztus0LCsJzw1ezwYi7c023qNiDN31rNYl1PM+ju3NVbfho5EWohl5kaAeFYXFHmVIRs0Ua3CxqewCC2L3LWxoj9/8UhN58ZLyUZLX2+OTvGVglk43WeRaPkFl7v3FVlgXFLBIZlj3ZFb/7PPQJK85KcXI78O0dfWLYoxsiNvEONhM/6fuF584EheEQTU56tRBwcBongeCx9tbpTkFD4Z9zwhk88eEaoV/L/oh/Mei1fLxpEuyg/sV3G2g1ZwDHYkfEPWz8ARYawyqCpi1V/45fxH+Rzcbtp71PhF95GkRnvlQxdvw7DKR1rASGAwc10NERLIw82qvOmOEcROHCODhX58rQ9BKaTIhK8HzPJGig7fWPa2DGNGT2P1PzbY1UtZVV5JpwheMApv5Di7gcUGKBWHNDAgEsr+TT/UoqhgCNjdAM1MbLifjKpCOgDi5OSNLvMFjBt+MhdbYMALYTCfvd6plLZevSG2HM54I0cFUSNJ/DNNx2qaJ41QHyjNNY7NlcCZ7EHh/7HUwVvUp3eR56/xf1zDm35+lLyy4+72Oky/Tzk+DDMjvjhXy1s4yJ0jVhna9EGT9JVO5T63Y4uI1UdrFTnPHmVQj+1BA51CjPWsySgH7riN3dxnnuoecSbEnIVU7uEg3ZqSe2H6X+A6LZm8kMPAWQNLHaJgk0C3id9sZ5SxoiRhOmiEhDuYcibudXeaUp6NP1YBPmwMfXrmOOZH1FD1/3LYQjsIh7Go6AbAH1zHb1xGGf4/HNjI0Sa8Z/+pqEbOYPqHvcy9W2J2O8XSLePs4PeqjnlxpKKzPoNsqj8cxqx9MjvC/5Fhn7eKnV/CWhcXK5PshpZWjPnuu1zLbz8XNTMOdt83f1ENJxtsrFij4+9faPvxUVa/9wpzCdF8KT93tBAtCMyTeBhmePcdgVLvCPRM5Jy4LNpyhmSc2E5K18HGJw9U45Y/6ISWMDfu5/dwmaT6T2C5JTxnbPi14eF0fblIyvpNEpu5VkTygFeGUipczab+Ucbp2NYxm7sVbDbve10JlKarTJ3vivE9D/5YokynH2fYc91mW4jfaA9+u8yU+rrwSrA/PmDbkaJWxzbjji1QlmJ5oHmZvbByaJrN4HyYGRKcaP8f2o8+4uT+5bcGO2rJthANQJSSuAy/qfU6ef814jSSa7YMKrlMckhh/7VrWwLq1GiA9rrKbzJwU+Z/jkU+g0FGywTPyAklEU7WUXdGRS4bI1AEfJuIvC741LWHPQpCARwGffyPbqX2DXaFoc8++6zTaFY+ASdL0WbmKjWdaUeVaHtR2C/L9+UQVeWm6MCydg184vUE2ofxfkZluVy2oVyIyyrZ9+FnemYazHCes2JSND6ay1oyoIllURFc2iUaeH5cbcP0h94y3u65SuOycSIqxkVJNp0AWK7rhrp5d5Ko+srlnXYdHB5OyIjWLldZUNfyuvUzPabze4I1Q9Ao5/K7nGWEFyV9YRa16wbBBk2S12ZLPDU4ZynfoLyTji6cTfqC6BGAQGjV326zMxuiFaM3lOYQEtEus/XZtRgFyjQTyu18ddz0fTiRHsiOoZucvL2yVB6FVTa6foa+VHCRj6SKSKrrjXH+Kae4vwXmD4hqnTn75CaweD4Cgiz72QDvXW4VxUD8vyF5L/FKYlBf2CBkjPX7RW6LbGWHV9evwjLLI9rg+apX+wT1ZksOCB1cb9LiaW+KHtcbw4UckkeLuUh5JfTb0xW8wre2ZN+BpC0Zfq26TL6D/7A+M5y gabriel@nix-pc"
        "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAGi0VtslfH6wVXDISGhCFiwcjX/87Qjk9qo4VAS4xJmgVnBVfB0rVlFBZy7PHolpuLvjDIuFhf0sWc7zgRauC77EUMajFgFbyxzBq7otImVyqQAFoU8jcHQMc6W9Z+9zI8Z4tbdbkyTOMcFU1dqacZGjK7bRyIijUepSEl81gAEA6NiGVwtcbEBr/WkiiN7SGYTbjUTmPBq1tXgNodKxz7lAQOG6EIuGhvxbdou//2SHkScUWtGTc8aamQY7GLBR4dD94c+Q4IxO6fKQx+T8xMR0bY1vOe1LsJ3hmD29Y9twEwezFCAK9fXyasMvWR25wDDFxSaOerWHQBrf72Xw1HEdIh2ocgDfM6Ja+4Xbd5ZvANnn1mWXNtHo3YYp5UwlAQ0wzi1X/kqAfGkfiAhwPuo0Wm1yl+Ln8jAo1+bIaCm8ItO33/gRyWFIl6PdOkdA4IVUSiiL1FJTAimPHzi7hRVBFmDei+rMisMegjgdfwICRA9naCv3WaW8xSHqGdG/6v9JoIgReGPo5iwpJLHXtbK3+GC4IC6qoohkX5UtbkH2x6qZQF2up6ToQFHYGhDQOZKnzd31XxRSa/F5bOV5H2PR6z5nCfzX/U0GAIemwPznHTiY9totAs+3yppUqAIjT9woJQianluI80fiMjhdQIj3Ojwrwl7xO4BMkyUENCrLzah5j9Y5lOns+Y7j7FLrRs1B0Nww5fK4XHRrwo9Nah1QodbXsu3cL56KYWvbul0BDO5tPRqpsVMEsQGMbthdZhfpwoFCCiww+X/y8hUujEAXlKsMLr+TRWVHq3LBEcVkxvHWAik+dcbysnIdv9+FwZ86Cb3p++/mfv5GC0odmqm+fTXbiwFNHRoCItBjIPyCBHhHk7Vi5wVsMMgBKkW+33Kvf4FMQJiuIe0L0jcOjDnuFvN+SWjL74pveV3PbOffHPHqXBv4CcjUuG7S86NnBEXedVJUHQxU2hp/6Y0pwvwIs6fjjDSj3olTJu69w6zFGVYRHAv+BvyJLI+WP0BZu2KxDK+c5Iab3P6BYiv28GmZLiWb5UuTWhKSnzClB+2TesPlC3jwVOQgnLu9c72Y61Biw2RgS4nwvECgXygke33AgcI3FwbIC4LSOk5EapJJAZrAlSnITjoqzGmP4kk+rf9xJybB2W8LTFFvMobxzsnd3S9jNgWNAzgvxqvz7DXuUVbGozUP0bDdU9LbN92R0bX/bmGRPUyJzJsgDvFRKKNWRXe9jlJW8SrrLqE0+WH3yhL/oU9frQpIihg7G5yuhK3NwJBrxjO3eU2n6co2NcVyLyFw7NrtB2WtY1j/4LG7ryfHCZnmKl4AzXn+mpo1Zbv9ZYgZ4D0+CEe3d7xqBKoKoHf8/FcsWgQTNI5Am44JnambHNgIYUa11bjnM08MnZ2rB4NhngBZlW5skXwIZhqMJKYnJ6gk03V1qBfvjgkXtiv+wm3LqvadMV48crBmvWYLe3LlC3gxrF04ICpv/W+RLYBHw/ICCT/R/UdpHMZsa0hZ5U+2L7brTR574AjpS2fEGcYj3NHy5seC0Dv+QNmLcceGJEBLJA9VcPH+ds5DB+s2kM9asrjbLJqtiPgZYqixxx6r0KWl5cQo9Kwh2xvqlqtEkucU9YeZp587otQEOXVXK37kSSrSvF/RtdLE0NeWqQwl9oJ3o0W+K6e7iJ+Tc3KDppoaaYffL2cvHVjW0LcTSkZb6XwgEXoQC/eKKQKbnHdjPfdZN1M/BUu4oEoaydIDaKf+Ruon0JEKO4vNJWMGOxCgHe/1FHD41LxZX gabriel@nix-notebook"
      ];
      hostKeys = [ "/etc/ssh/ssh_initrd_ed25519_key" ];
    };
  };
  networking.useNetworkd = true;
  services = {
    "4get".enable = true;
    any2nix.enable = true;
    flaresolverr.enable = true;
    pulseaudio.enable = false;
    restic.backups.google-drive.pruneOpts = [
      "--keep-daily 7"
      "--keep-weekly 5"
      "--keep-monthly 6"
    ];
    silverbullet.enable = true;
  };
  systemd.network.networks."10-lan" = {
    matchConfig.Name = "en* eth*";
    networkConfig.DHCP = "yes";
  };
  time.timeZone = "America/Sao_Paulo";
}
