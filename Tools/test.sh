#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p .build
xcrun swiftc -swift-version 6 -D HEADLESS -parse-as-library \
    App/Runtime.swift App/Graphics.swift App/MIDP.swift App/Game.swift Tools/Test.swift -o .build/test-swift
if [ "$#" -eq 0 ]; then
    export CHECK_TRAINING=1
    set -- 25:40:610 45:240:165 65:40:610 85:40:610 105:40:610 125:40:610 145:370:300 165:370:300 185:40:610 205:40:610 220:132:246 235:148:370 250:350:400 265:350:400 280:40:610
fi
.build/test-swift "$@"
