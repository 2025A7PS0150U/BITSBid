#!/bin/sh
set -eu
cd "$(dirname "$0")"
java -jar BITSBid.jar "$@"
