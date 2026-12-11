#!/bin/sh
set -eu
cd "$(dirname "$0")"
sh build.sh
javac --release 17 -cp out:lib/hsqldb.jar -d out tests/ProjectTest.java
java -cp out:lib/hsqldb.jar bitsbid.ProjectTest
