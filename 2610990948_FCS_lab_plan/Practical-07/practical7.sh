#!/bin/bash
# Practical 7: Git basics
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
git config --list

mkdir ~/git_demo
cd ~/git_demo
git init
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status
git add README.md
git add .
git status
git commit -m "Initial commit: Add README.md and app.js"
git status
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"
git log
git log --oneline
git log --stat
