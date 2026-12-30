#!/bin/bash
# Level 8: Multi-File Searcher
# Finds which .log files contain a word
grep -l "ERROR" logs/*.log
# grep -l "$1" logs/*.log searches for word inputed by user
grep -l "$1" logs/*.log