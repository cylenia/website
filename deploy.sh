#!/usr/bin/env bash

cd /usr/local/share/website

git pull
npm ci
npm run build

rsync -a --delete dist/ /var/www/website/
