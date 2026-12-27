# BIRD.kak

Syntax highlighting for BIRD 2 and BIRD 3 routing configurations in Kakoune.

## Installation

```sh
git clone --depth 1 --branch v0.1.0 https://github.com/bird-chinese-community/BIRD.kak "${XDG_CONFIG_HOME:-$HOME/.config}/kak/BIRD.kak"
```

Add this line to your `kakrc` and open `bird.conf`.

```kak
source "%val{config}/BIRD.kak/rc/bird.kak"
```

The plugin sets the filetype to `bird` for `bird.conf`, `bird2.conf`,
`bird3.conf`, `bird6.conf` and files ending in `.bird`, `.bird2`, `.bird3`
or `.bird6`. To highlight another file, run `:set-option buffer filetype bird`.

## Tree-sitter

The built-in highlighter works with Kakoune alone. If you already use
[kak-tree-sitter](https://sr.ht/~hadronized/kak-tree-sitter/), you can
switch to [tree-sitter-bird](https://github.com/bird-chinese-community/tree-sitter-bird).

1. Merge [kak-tree-sitter.toml](kak-tree-sitter.toml) into
   `$XDG_CONFIG_HOME/kak-tree-sitter/config.toml` (normally
   `~/.config/kak-tree-sitter/config.toml`). Append the four group names
   to your existing `highlight.groups` list if you have one.
2. Run `ktsctl sync bird` with Git and a C compiler on your path.
3. Source the plugin before starting kak-tree-sitter. For the default
   Kakoune color scheme, add the following line after the plugin in
   `kakrc`. It maps Tree-sitter captures to standard faces in BIRD buffers.

```kak
source "%val{config}/BIRD.kak/examples/bird-faces.kak"
```

Restart kak-tree-sitter and open a new Kakoune session. The grammar and
queries are pinned to the same commit. Run `ktsctl query bird` to see the
installed revision and paths.

## License

[GPL-3.0-only](LICENSE)
