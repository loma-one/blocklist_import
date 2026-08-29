#!/bin/bash

## original author: @gunchleoc@mastodon.scot
## maintainer: @feb@loma.ml

FRIENDICA_HOME=/var/www/html/friendica      # Pfad zu deiner Friendica-Installation
SCRIPT_HOME=/home/scripts                   # Ablageort des Skript

test -f "$SCRIPT_HOME/owndenylist.conf" || touch "$SCRIPT_HOME/owndenylist.conf"
test -d "$SCRIPT_HOME/disposable-email-domains" || git clone https://github.com/disposable-email-domains/disposable-email-domains.git "$SCRIPT_HOME/disposable-email-domains"
test -d "$SCRIPT_HOME/disposable" || git clone https://github.com/disposable/disposable.git "$SCRIPT_HOME/disposable"

echo "Updating Repositories..."
cd "$SCRIPT_HOME/disposable-email-domains/" && git pull > /dev/null
cd "$SCRIPT_HOME/disposable/" && git pull > /dev/null

echo "Processing blocklists..."
cat "$SCRIPT_HOME/disposable-email-domains/disposable_email_blocklist.conf" \
    "$SCRIPT_HOME/disposable/domains.txt" \
    "$SCRIPT_HOME/owndenylist.conf" | \
    grep -v '^#' | grep -v '^[[:space:]]*$' | tr '[:upper:]' '[:lower:]' | sort -u > "$SCRIPT_HOME/final_denylist.tmp"

BLOCKLIST_STRING=$(tr '\n' ',' < "$SCRIPT_HOME/final_denylist.tmp" | sed 's/,/, /g' | sed 's/, $//')

cd "$FRIENDICA_HOME"

echo "Writing blocklist to Friendica configuration..."
bin/console config system disallowed_email "$BLOCKLIST_STRING"

echo "Cleaning up temporary files..."
rm "$SCRIPT_HOME/final_denylist.tmp"

echo "Done!"
