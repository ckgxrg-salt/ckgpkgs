_: prev: {
  euphonica = prev.euphonica.overrideAttrs (
    _: _: {
      patches = [
        ./mpd-query.patch
      ];
    }
  );
}
