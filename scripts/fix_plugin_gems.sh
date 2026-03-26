#!/bin/bash
set -e

REDMINE_PATH="../redmine" # or "."
echo "🔍 Checking plugin Gemfiles in $REDMINE_PATH/plugins ..."

for plugin in "$REDMINE_PATH/plugins"/*; do
  [ -d "$plugin" ] || continue
  GEMFILE="$plugin/Gemfile"
  if [ -f "$GEMFILE" ]; then
    echo "✅ Found Gemfile in $(basename "$plugin")"
    
    # Try to install plugin gems
    bundle install --gemfile="$GEMFILE" --jobs $(nproc) --retry 3 || {
      echo "⚠️  Could not install some gems for plugin $(basename "$plugin")"
      echo "Run: bundle update --gemfile=$GEMFILE"
    }
  else
    echo "❌ No Gemfile in $(basename "$plugin")"
  fi
done

echo "🎯 All plugin gem checks done."