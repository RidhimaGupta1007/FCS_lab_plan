#!/bin/bash
# Practical 3: Directory commands
pwd
mkdir -pm 755 app/build/logs/2026
ls -ld app app/build/logs/2026

# Logical and physical path through a symbolic link
ln -s /var/www/html link_dir      # needs /var/www/html to exist
cd link_dir
pwd -L
pwd -P
cd -

mkdir -pv grandparent/parent/nested
rmdir -pv grandparent/parent/nested
