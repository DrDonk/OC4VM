#!/usr/bin/env zsh
rm -rf /Volumes/OPENCORE/.fseventsd; dot_clean -m /Volumes/OPENCORE; SetFile -a C /Volumes/OPENCORE; diskutil eject force /Volumes/OPENCORE