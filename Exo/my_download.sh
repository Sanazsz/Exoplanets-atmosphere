#!/bin/bash

# Number of parallel jobs
JOBS=4

# File containing the list of rsync sources
INPUT_FILE="filelist.txt"

# Directory where you want to save the downloads
DEST_DIR="."

# Run rsync in parallel using GNU Parallel
cat "$INPUT_FILE" | parallel -j "$JOBS" '
  echo "Syncing: wget  {}"
  rsync -avz {} '"$DEST_DIR"' || echo "{}" >> failed_files.txt
'
