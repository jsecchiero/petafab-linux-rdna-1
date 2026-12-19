# PETAFAB on Linux RDNA-1

Runs at **~200 FPS on an AMD Radeon RX 5700 XT**.
Uses [DirectMesh v1.4](https://github.com/lonewolf0622/Mesh-Shaders-for-Rdna-1-/releases/tag/directmesh-v1.4)
for per-game mesh/task shader support. Experimental; GPU hangs remain possible.

Requires x86-64 Linux, Nix with flakes, and Steam with PETAFAB, Proton Experimental,
and Steam Linux Runtime 4 installed in `~/.local/share/Steam`. Keep Steam open.

Play it via:

```sh
nix run github:jsecchiero/petafab-linux-rdna-1 -- --launch
```

Add `--debug` before `--launch` for diagnostics. Logs stay outside this project,
under `${XDG_STATE_HOME:-$HOME/.local/state}/petafab-directmesh/`.
