#!/bin/bash
set -e

export FLEX_HOME=$AIR_HOME
OUT_DIR="build"
SWF="$OUT_DIR/habbo.swf"
CONFIG="./obj/HabboConfig.xml"
ERROR_LOG="errors.txt"

export _JAVA_OPTIONS="-XX:+UseG1GC"

mkdir -p "$OUT_DIR"
> "$ERROR_LOG"   # Clear previous error log

echo "Starting build..."

# Run compiler, show everything, but only save ERROR lines
/usr/bin/java -jar ./compiler/flex_sdk_4/lib/mxmlc.jar \
    +flexlib=./compiler/flex_sdk_4/frameworks \
    -load-config+=$CONFIG \
    -debug=true \
    -o "$SWF"

cp -v "$SWF" /Users/laynester/Sites/r39/
# adt \
#     -package \
#     -storetype pkcs12 \
#     -keystore cert.p12 \
#     -storepass password \
#     -target bundle \
#     build/Habbo.app \
#     obj/application.xml \
#     -C build habbo.swf \
#     -C build config.ini