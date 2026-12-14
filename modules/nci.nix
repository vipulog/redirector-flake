{inputs, ...}: {
  imports = [inputs.nci.flakeModule];

  perSystem = {
    nci = {
      projects.redirector = {
        path = inputs.redirector;
        profiles.release.runTests = false;
        drvConfig.mkDerivation.meta.mainProgram = "redirector";
      };
    };
  };
}
