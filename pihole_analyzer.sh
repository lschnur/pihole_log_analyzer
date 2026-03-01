#!/bin/bash

LOGFILE=""
REGEX=""
SHOW_TOP=false

usage() {
    cat <<EOF
Usage: $(basename "$0") -f <logfile> -r <regex> [OPTIONS]

Simple Pi-hole log analyzer. Searches the log for domains matching a regex
and optionally shows the top domains.

Required:
  -f <file>     Path to Pi-hole log file
  -r <regex>    Regular expression to search for

Options:
  -t            Show top 10 matching domains
  -h            Show this help message

Examples:
  $(basename "$0") -f /var/log/pihole/pihole.log -r "google"
  $(basename "$0") -f pihole.log -r "ads" -t
EOF
    exit 0
}

error() {
    echo "ERROR: $1" >&2
    exit 1
}

# Parse options
while getopts ":f:r:th" opt; do
    case $opt in
        f) LOGFILE="$OPTARG" ;;
        r) REGEX="$OPTARG" ;;
        t) SHOW_TOP=true ;;
        h) usage ;;
        :) error "Option -$OPTARG requires an argument." ;;
        \?) error "Invalid option: -$OPTARG. Use -h for help." ;;
    esac
done

# Validate required args
[[ -z "$LOGFILE" ]] && error "Missing -f <logfile>"
[[ -z "$REGEX" ]] && error "Missing -r <regex>"
[[ ! -f "$LOGFILE" ]] && error "File not found: $LOGFILE"
[[ ! -r "$LOGFILE" ]] && error "Cannot read file: $LOGFILE"

echo "Searching for domains matching regex: $REGEX"
echo

# Extract matching domains
MATCHES=$(grep -Eo "query\[[A-Z]+\] [^ ]+" "$LOGFILE" | awk '{print $2}' | grep -E "$REGEX")

if [[ -z "$MATCHES" ]]; then
    echo "No matches found."
    exit 0
fi

echo "Total matches: $(echo "$MATCHES" | wc -l)"

if $SHOW_TOP; then
    echo
    echo "Top 10 matching domains:"
    echo "$MATCHES" | sort | uniq -c | sort -rn | head -n 10
fi
