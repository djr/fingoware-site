#!/bin/sh
# Uploads the site to DreamHost. Only touches ~/fingoware.com on the server
# (the same account hosts other domains) and never deletes remote files,
# so DreamHost's own robots.txt, agents.txt, favicons, and .dh-diag stay put.
set -eu

cd "$(dirname "$0")"

rsync -av \
    -e "ssh -i $HOME/.ssh/fingoware_dreamhost -o IdentitiesOnly=yes" \
    --exclude '.git' \
    --exclude '.DS_Store' \
    --exclude 'CNAME' \
    --exclude 'deploy.sh' \
    ./ fingoware@pdx1-shared-a2-03.dreamhost.com:fingoware.com/
