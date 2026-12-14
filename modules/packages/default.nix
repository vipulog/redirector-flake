{
  perSystem = {config, ...}: {
    packages = rec {
      default = redirector;
      redirector = config.nci.outputs.redirector.packages.release;
    };
  };
}
