#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p out
javac --release 17 -cp lib/hsqldb.jar -d out src/bitsbid/*.java
jar cfm BITSBid.jar manifest.mf -C out bitsbid
