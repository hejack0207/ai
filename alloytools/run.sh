#!/bin/sh
# 无头运行某个 .als 模型里的所有 run/check 命令
# 用法: ./run.sh examples/ecommerce_buggy.als
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR" || exit 1
if [ -z "$1" ]; then echo "usage: $0 <model.als>"; exit 2; fi
javac -cp alloy.jar AlloyCheck.java
java -cp ".:alloy.jar" AlloyCheck "$1"
