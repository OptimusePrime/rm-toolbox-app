#!/bin/bash
rm -rf output-pc
mkdir -p output-pc/backend
cp icon.png manifest.json output-pc
rcc --binary -o output-pc/resources.rcc application.qrc
cd backend
go build -o ../output-pc/backend/entry
cd ..
rm -r /home/optimuseprime/Projects/rm-appload/applications_root/output-pc
cp -r ./output-pc /home/optimuseprime/Projects/rm-appload/applications_root
cd /home/optimuseprime/Projects/rm-appload/
./appload
