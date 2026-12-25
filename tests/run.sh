#!/bin/sh
# Runs every game with the real Yasin compiler and checks that it finishes and prints something.
# Uses `yasin` from $YASIN or PATH; otherwise builds the compiler once into .yasin/.
set -eu
newer="guess race rocket treasure"                    # need two-input definitions («لـ»), not in the published compiler yet
cd "$(dirname "$0")/.."
yasin=${YASIN:-$(command -v yasin || true)}            # YASIN must be a full path
if [ -z "$yasin" ]; then
  version=8bba76eec04d68c2631c25faf3d1607e16f55125       # the compiler version the games are tested with
  [ -d .yasin/.git ] || git init -q .yasin
  git -C .yasin fetch -q --depth 1 https://github.com/Azzam-Alrashed/Yasin "$version"
  git -C .yasin checkout -q "$version"
  make -s -C .yasin build/yasin
  yasin=$PWD/.yasin/build/yasin
fi
here=$PWD; place=$(mktemp -d); trap 'rm -rf "$place"' EXIT
printf 'قوةُ الأساسِ للأسِّ هي الأساسُ مضروبًا في الأسِّ.\nاكتبْ ٥.\n' > "$place/probe.يس"
skip=$newer
if "$yasin" سي "$place/probe.يس" > /dev/null 2>&1; then skip=; fi    # this compiler has «لـ»: run all nine
for game in doom/دووم football/مباراة guess/خمن madagish/مداقش pacman/باك-مان race/سباق rocket/صاروخ treasure/كنز zombies/زومبي; do
  case " $skip " in *" ${game%%/*} "*) echo "SKIPPED $game: needs a newer compiler"; continue;; esac
  for turn in 1 2; do                                    # the second run plays a different round
    (cd "$place" && timeout 120 "$yasin" شغّل "$here/$game.يس") > "$place/out" 2>&1 || { tail -20 "$place/out"; echo "failed: $game"; exit 1; }
    [ -s "$place/out" ] || { echo "printed nothing: $game"; exit 1; }
  done
  echo "ok $game"
done
