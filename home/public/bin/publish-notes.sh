#!/bin/bash

# Define paths for private and public notes
private_dir="$HOME/notes/"
public_dir="$HOME/public-notes"

# Find and copy all .org files with the _public tag
find "$private_dir" -type f -name "*.org" | while read -r file; do
  if grep -q "#\+filetags:.*:public:" "$file"; then
    # Create corresponding directory structure if needed
    rel_path="${file#$private_dir/}"
    dest_dir="$public_dir/$(dirname "$rel_path")"
    mkdir -p "$dest_dir"

    # Copy file to the public directory
    echo cp "$file" "$public_dir/$rel_path"
  fi
done

# Commit and push changes in the public repository
# cd "$public_dir"
# git add .
# git commit -m "Update public notes"
# git push origin main
