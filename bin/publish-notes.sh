#!/bin/bash
# Publish my public denote notes

# This is currently the main notes directory
#  - I call it "private", in that things here are not automatically pushed
private_dir="${HOME}/stow/home.private.notes/notes"

#
public_dir="/home/gmj/stow/home.public.notes/home/public/"

 This is a separate git repo.  Things in the private repo
# with the "_public" keyword are copied here.
public_git_dir="/home/gmj/stow/home.public.notes"

rsync  -av --include='*/' --include='*__*public*.org'  --exclude='*' "${private_dir}" "${public_dir}"
# Define paths for private and public notes


# Commit and push changes in the public repository
cd "$public_dir" || exit 1
git add .
git commit -m "Update public notes"
cd "$public_git_dir"
git push 
