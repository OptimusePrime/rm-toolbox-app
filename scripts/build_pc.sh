#!/bin/bash
rm -rf output-pc
mkdir -p output-pc/backend
cp icon.png manifest.json output-pc
rcc --binary -o output-pc/resources.rcc application.qrc
cd backend
go build -o ../output-pc/backend/entry
cd ..
