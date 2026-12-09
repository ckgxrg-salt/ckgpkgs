final: prev: {
  waypaper = prev.waypaper.overrideAttrs (
    finalAttrs: prevAttrs: {
      version = "2.9";

      src = final.fetchFromGitHub {
        inherit (prevAttrs.src) owner repo;
        tag = finalAttrs.version;
        hash = "sha256-WrtbA1V+JBimr+VR0rOf/FFT6tzUXCvV8Ut8O1M2ElQ=";
      };

      patches = [
        ./force-background.patch
      ];
    }
  );
}
