#!/bin/bash
# Practical 9: GitHub repository and synchronization
# Replace YOUR_USERNAME with your GitHub username
mkdir ~/github-sync-demo
cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/github-sync-demo.git
git remote -v
git push -u origin main

cd ~
git clone https://github.com/YOUR_USERNAME/github-sync-demo.git cloned_project
cd ~/cloned_project
git log --oneline
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
