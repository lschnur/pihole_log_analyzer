This project contains a small Bash script that searches Pi-hole DNS log files for domains that match a regular expression. Pi-hole logs contain many DNS queries, and this script makes it easier to find patterns such as ad domains, service traffic, or anything else the user wants to search for. It is useful because it saves time and avoids manually scanning large log files.

Purpose:
The script reads a Pi-hole log file, searches for domains that match a regex, counts how many times they appear, and can optionally show the top 10 matching domains.

Usage:
pihole_analyzer -f <logfile> -r <regex> [OPTIONS]

Required arguments:
-f <file>    Path to the Pi-hole log file
-r <regex>   Regular expression to search for

Optional arguments:
-t           Show top 10 matching domains
-h           Show help information

Examples:
pihole_analyzer -f /var/log/pihole/pihole.log -r "google"
pihole_analyzer -f /var/log/pihole/pihole.log -r "ads" -t
pihole_analyzer -f /var/log/pihole/pihole.log.1 -r "\.com$"

Input files:
Pi-hole logs are usually located in /var/log/pihole/.
A sample log file (sample_pihole.log) is included for testing.
