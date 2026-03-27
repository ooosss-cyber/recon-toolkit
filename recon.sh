#!/bin/bash

echo "[+] Running subdomain scan..."

subfinder -d $1 > subs.txt
assetfinder --subs-only $1 >> subs.txt

sort -u subs.txt -o subs.txt

echo "[+] Done. Results saved in subs.txt"
