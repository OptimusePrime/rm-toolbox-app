#!/bin/bash
rm -rf output-rm
mkdir -p output-rm/backend
cp icon.png manifest.json output-rm
rcc --binary -o output-rm/resources.rcc application.qrc
cd backend
GOOS=linux GOARCH=arm go build -o ../output-rm/backend/entry
cd ..
