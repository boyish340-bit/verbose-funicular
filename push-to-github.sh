#!/bin/bash
# Push to GitHub Script
repo_name="dropship-storefront"
echo "Creating and pushing to $repo_name..."
gh repo create $repo_name --public --source=. --remote=origin || git remote add origin "https://github.com/$(gh api user -q .login)/$repo_name.git"
git push -u origin main
