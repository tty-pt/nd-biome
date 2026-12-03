all := libnd-biome

LDLIBS-libnd-biome := -lxylem -laxil-nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-biome-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-biome-Windows := -lstele
LDFLAGS-libnd-biome-Windows := -Wl,--export-all-symbols
FOLDER := nd

-include ttypt/include.mk
