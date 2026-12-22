#!/bin/sh
# Regenerate only from the inspected 1.9.2 build: method offsets are version-specific.
set -eu
cd "$(dirname "$0")/.."
jar=Stolen-in-60-Seconds_J2ME_EN_v192.jar
ruby --disable-gems -rdigest -e 'abort "Unexpected game build" unless Digest::SHA256.file(ARGV.first).hexdigest == "7fb9c150df2cac60086eb460ab24bc7a2ac14a0b4835b8ddf65ff3716fcfde99"' "$jar"
mkdir -p .build/original App
unzip -qo "$jar" '?.class' MM.class 'dat/*' -d .build/original
cp -R .build/original/dat App/
ruby --disable-gems Tools/classes.rb > .build/references.txt
ruby --disable-gems Tools/translate.rb
ruby --disable-gems Tools/bank.rb
