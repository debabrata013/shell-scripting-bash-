# Linux Text Processing & File Search Notes (`awk`, `sed`, `grep`, `find`)

Yeh notes DevOps log analysis, text processing, aur file searching ke quick recap ke liye hain. Saare examples `l1.log` (Oracle Data Loader sample log) ke upar based hain.

---

## Table of Contents
1. [Sample Log Setup (`demolog/l1.log`)](#1-sample-log-setup)
2. [`awk` — Column & Pattern Processing](#2-awk--column--pattern-processing)
3. [`sed` — Stream Editor (Find & Replace / Delete)](#3-sed--stream-editor)
4. [`grep` — Pattern Searching](#4-grep--pattern-searching)
5. [`find` — File & Directory Searching](#5-find--file--directory-searching)
6. [Quick Cheat Sheet](#6-quick-cheat-sheet)
7. [Real-World Combined One-Liners](#7-real-world-combined-one-liners)

---

## 1. Sample Log Setup

```bash
mkdir demolog
cd demolog/
# Sample log lines ko l1.log mein save karo (echo "..." >> l1.log)
ls
cat l1.log
head -n 3 l1.log
```

Sample log format:
```text
[2010-04-24 07:51:54,393] DEBUG - [main] BulkOpsClient.main(): Execution begin.
[2010-04-24 07:51:54,393]  INFO - [main] Attempting to log in...
[2010-04-24 07:51:55,862] DEBUG - [main] There was an error sending the SOAP request to web service: SBL-ODU-01005
```

---

## 2. `awk` — Column & Pattern Processing

`awk` har line ko fields (`$1`, `$2`, `$3`, ...) mein todta hai (default separator: space/tab).

### Basic Syntax
```bash
awk 'pattern { action }' filename
```

### Aaj ki Practice Commands (`l1.log`)
```bash
# Poori file print karo
awk '{print}' l1.log

# Sirf 1st column (date) print karo
awk '{print $1}' l1.log

# Specific columns print karo (time, log level, thread, message start)
awk '{print $2, $3, $5, $6}' l1.log

# Sirf INFO wali lines ke specific columns
awk '/INFO/ {print $2, $3, $5, $6}' l1.log

# Output ko nayi file mein save karo
awk '/INFO/ {print $2, $3, $5, $6}' l1.log >> only-info.log
cat only-info.log
```

### Important Difference: `,` vs `|` in `awk`
```bash
# ❌ Galat: Yeh literally "INFO,DEBUG" string dhoondhega
awk '/INFO,DEBUG/ {print $2, $3, $5, $6}' l1.log

# Range pattern: INFO line se lekar next DEBUG line tak sab print karega
awk '/INFO/,/DEBUG/ {print $2, $3, $5, $6}' l1.log

# ✅ OR condition: INFO ya DEBUG dono mein se koi bhi match ho
awk '/INFO|DEBUG/ {print $2, $3, $5, $6}' l1.log
```

### Useful `awk` Options & Built-in Variables
| Variable / Option | Meaning | Example |
|---|---|---|
| `$0` | Poori line | `awk '{print $0}' l1.log` |
| `$1, $2, ...` | Column 1, 2, ... | `awk '{print $1, $3}' l1.log` |
| `$NF` | Last column | `awk '{print $NF}' l1.log` |
| `NF` | Total columns in line | `awk '{print NF}' l1.log` |
| `NR` | Current line number | `awk '{print NR, $0}' l1.log` |
| `-F` | Custom delimiter | `awk -F':' '{print $1}' /etc/passwd` |

### Extra Useful `awk` Examples
```bash
# INFO lines count karo
awk '/INFO/ {count++} END {print "Total INFO:", count}' l1.log

# Line number ke saath error lines dekho
awk '/error|ERROR/ {print NR, $0}' l1.log

# Sirf pehli 5 lines print karo
awk 'NR<=5' l1.log

# Specific delimiter (comma ya equals) ke saath
awk -F'=' '/routingurl/ {print $2}' l1.log
```

---

## 3. `sed` — Stream Editor

`sed` file ko line-by-line read karke text replace, delete, ya insert karne ke kaam aata hai.

### Basic Syntax
```bash
sed [options] 'command' filename
```
> **Tip:** `-i` flag file ko **in-place** (permanently) modify karta hai. Pehle bina `-i` ke test karo!

### Common `sed` Commands
```bash
# Find & Replace (har line mein sirf pehla match)
sed 's/DEBUG/TRACE/' l1.log

# Global Replace (har line mein saare matches)
sed 's/oracle/admin/g' l1.log

# Case-insensitive replace
sed 's/error/WARNING/gi' l1.log

# File mein directly save karo (-i flag)
sed -i 's/DEBUG/TRACE/g' l1.log
# Backup ke saath in-place edit (safer!)
sed -i.bak 's/DEBUG/TRACE/g' l1.log

# Specific line number delete karo (e.g., line 1)
sed '1d' l1.log

# Range of lines delete karo (line 1 se 5)
sed '1,5d' l1.log

# Pattern match hone wali lines delete karo (e.g., saari DEBUG lines hatao)
sed '/DEBUG/d' l1.log

# Empty/blank lines delete karo
sed '/^$/d' l1.log

# Sirf specific line print karo (-n aur p ke saath)
sed -n '5p' l1.log

# Line 1 se 10 tak print karo
sed -n '1,10p' l1.log

# Sirf INFO wali lines print karo
sed -n '/INFO/p' l1.log

# Replace karte waqt slash (/) conflict se bachne ke liye # ya | use karo
sed 's|http://sdchs20n263.us.oracle.com|https://example.com|g' l1.log
```

---

## 4. `grep` — Pattern Searching

`grep` files ya command output mein specific text/regex dhoondhne ke liye use hota hai.

### Basic Syntax
```bash
grep [options] 'pattern' filename
```

### Common `grep` Flags
| Flag | Use | Example |
|---|---|---|
| `-i` | Case-insensitive | `grep -i "error" l1.log` |
| `-n` | Line number dikhao | `grep -n "INFO" l1.log` |
| `-v` | Invert match (exclude) | `grep -v "DEBUG" l1.log` |
| `-c` | Count matching lines | `grep -c "INFO" l1.log` |
| `-r` | Recursive search in directory | `grep -r "error" demolog/` |
| `-l` | Sirf matching file names | `grep -rl "SBL-ODU" demolog/` |
| `-w` | Exact whole word match | `grep -w "main" l1.log` |
| `-E` | Extended regex (OR, etc.) | `grep -E "INFO|error" l1.log` |
| `-A 2` | Match ke baad 2 lines | `grep -A 2 "SBL-ODU" l1.log` |
| `-B 2` | Match se pehle 2 lines | `grep -B 2 "SBL-ODU" l1.log` |
| `-C 2` | Match ke aage-peeche 2 lines | `grep -C 2 "SBL-ODU" l1.log` |

### Practical Examples
```bash
# Saari INFO lines dhoondho
grep "INFO" l1.log

# Error case-insensitive + line number ke saath
grep -in "error" l1.log

# DEBUG lines hata ke baaki sab dekho
grep -v "DEBUG" l1.log

# Count kitni baar SOAP mention hua hai
grep -c "SOAP" l1.log

# Multiple patterns ek saath (OR)
grep -E "INFO|error|PASSED" l1.log

# Context ke saath error check karo (pehle & baad ki 2 lines)
grep -C 2 "SBL-ODU-01005" l1.log
```

---

## 5. `find` — File & Directory Searching

`find` directory tree ke andar files aur folders ko name, type, size, time, ya permission ke basis par dhoondhta hai.

### Basic Syntax
```bash
find <path> <conditions> <action>
```

### By Name & Type
```bash
# Current directory mein .log files dhoondho
find . -name "*.log"

# Case-insensitive name search
find . -iname "*.log"

# Sirf files (-type f)
find . -type f

# Sirf directories (-type d)
find . -type d
```

### By Size
```bash
# 10MB se badi files
find /var/log -type f -size +10M

# 1KB se chhoti files
find . -type f -size -1k

# Empty files/folders
find . -empty
```

### By Time
```bash
# Last 7 days mein modified files
find . -type f -mtime -7

# 30 days se purani .log files
find /var/log -name "*.log" -mtime +30

# Last 60 minutes mein modified files
find . -type f -mmin -60
```

### By Permissions & Actions
```bash
# Exact permission wali files
find . -type f -perm 644

# Max depth limit (sirf current folder, subfolders nahi)
find . -maxdepth 1 -name "*.log"

# Match hone wali files delete karo
find . -name "*.bak" -delete

# Har found file par command run karo (-exec)
find . -name "*.log" -exec grep -i "error" {} +

# 30 din purane logs delete karo (safe: pehle bina -delete ke check karo!)
find /var/log -name "*.log" -mtime +30 -exec ls -lh {} \;
```

---

## 6. Quick Cheat Sheet

| Tool | Best For | Simple Example |
|---|---|---|
| `grep` | Lines filter / search karna | `grep -in "error" l1.log` |
| `awk` | Columns nikalna & stats/math | `awk '/INFO/ {print $2, $3}' l1.log` |
| `sed` | Text replace / delete karna | `sed 's/DEBUG/INFO/g' l1.log` |
| `find` | Files / folders search karna | `find . -name "*.log" -mtime -1` |

---

## 7. Real-World Combined One-Liners

```bash
# 1. Saari .log files mein error lines line number ke saath dhoondho
find . -name "*.log" -exec grep -in "error" {} +

# 2. DEBUG hatao, sirf time aur message ke last words nikalo
grep -v "DEBUG" l1.log | awk '{print $2, $3, $5, $6}'

# 3. Log level count summary (DEBUG vs INFO)
awk '{print $3}' l1.log | sort | uniq -c

# 4. INFO lines filter karke password mask replace karo
grep "INFO" l1.log | sed 's/oracle\/oracle/****\/****/g'
```
