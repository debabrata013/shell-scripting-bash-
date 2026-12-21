# Essential Linux / Bash CLI Notes

Quick reference for file searching, text processing, log analysis, and archiving commands used daily in DevOps.

---

## 1. `find` — Search Files & Directories

**Definition:** Searches for files and folders inside a directory tree by name, type, size, or modified time.

**Use Cases:**
- Locate config files (`.conf`, `.yml`, `.env`) across servers
- Find large files eating up disk space
- Clean up or archive old logs/backups

**Useful Demos:**
```bash
# Search by exact file or folder name
find /etc/nginx -type f -name "nginx.conf"
find . -type d -name "templates"

# Case-insensitive wildcard search (hide permission errors)
find / -type f -iname "*.log" 2>/dev/null

# Find files larger than 100MB
find /var/log -type f -size +100M

# Find files modified in the last 7 days (or older than 7 days: +7)
find /var/log/nginx -type f -mtime -7

# Skip node_modules and .git folders
find . -type f -name "*.js" -not -path "*/node_modules/*" -not -path "*/.git/*"
```

---

## 2. `grep` — Search Text Inside Files

**Definition:** Searches for matching text or regex patterns inside files or piped command output.

**Use Cases:**
- Find errors or specific keywords in logs
- Search where a variable or port is used in configs/code
- Filter output from `ps`, `netstat`, `env`, etc.

**Useful Demos:**
```bash
# Search case-insensitively with line numbers
grep -in "error" /var/log/nginx/backend.error.log

# Recursive search across a directory
grep -rn "proxy_pass" /etc/nginx/

# Show 3 lines before & after each match (great for stack traces)
grep -C 3 "502 Bad Gateway" app.log

# Invert match: show lines NOT matching (skip comments & blank lines)
grep -v "^#" /etc/nginx/nginx.conf | grep -v "^$"

# Count matching lines or list only matching filenames
grep -c "ERROR" app.log
grep -rl "API_KEY" ./src
```

---

## 3. `awk` — Process & Extract Columns

**Definition:** Splits each line into fields (`$1`, `$2`, ..., `$NF`) and formats, filters, or summarizes structured text/logs.

**Use Cases:**
- Extract specific columns (IPs, status codes, URLs) from logs
- Filter rows by numeric conditions (e.g., 4xx/5xx status codes, slow requests)
- Sum values or count occurrences

**Useful Demos:**
```bash
# Print 1st and 9th column (IP and HTTP status in Nginx access log)
awk '{print $1, $9}' /var/log/nginx/access.log

# Filter rows where column 9 (status code) >= 500
awk '$9 >= 500 {print $1, $7, $9}' /var/log/nginx/access.log

# Custom delimiter (-F): print usernames from /etc/passwd
awk -F: '{print $1, $7}' /etc/passwd

# Sum column 2 values (e.g., total file sizes or memory)
ls -l | awk '{sum += $5} END {print "Total bytes:", sum}'

# Print last field of every line ($NF)
echo "/var/log/nginx/app.access.log" | awk -F/ '{print $NF}'
```

---

## 4. `sed` — Stream Edit / Find & Replace

**Definition:** Edits text in a stream or file without opening an editor (mainly search-and-replace or deleting lines).

**Use Cases:**
- Replace ports, domains, or env values in config files automatically
- Print a specific line range from large logs
- Strip comments or blank lines

**Useful Demos:**
```bash
# Replace text (first match per line vs all matches with 'g')
sed 's/3000/8080/g' backend.conf

# Edit file in-place (Linux: -i, macOS: -i '')
sed -i.bak 's/example.com/myapp.com/g' site.conf

# Delete lines matching a pattern (e.g., comment lines)
sed '/^#/d' nginx.conf

# Print only lines 10 to 25 of a file
sed -n '10,25p' app.log
```

---

## 5. `zip` & `unzip` — Compress & Extract `.zip`

**Definition:** Creates and extracts cross-platform `.zip` archive files.

**Use Cases:**
- Package website builds (`dist/`), Lambda functions, or configs for upload/download
- Back up directories while skipping heavy folders like `node_modules`

**Useful Demos:**
```bash
# Zip a single file or whole folder recursively (-r)
zip app.zip index.html style.css
zip -r build.zip dist/

# Zip folder while excluding node_modules and .git
zip -r project.zip . -x "node_modules/*" ".git/*"

# List contents without extracting
unzip -l build.zip

# Extract into a specific folder (-d)
unzip build.zip -d /var/www/react-app/
```

---

## 6. `tar` — Standard Linux Archiving (`.tar.gz`)

**Definition:** Bundles multiple files/folders into one archive and compresses it (usually with gzip `.tar.gz`), preserving Linux file permissions.

**Use Cases:**
- Server backups, log archiving, and transferring releases between Linux servers
- Extracting downloaded Linux software packages

**Useful Demos:**
```bash
# Create compressed .tar.gz archive (c=create, z=gzip, f=file)
tar -czvf backup.tar.gz /etc/nginx /var/www/html

# Exclude folders while creating archive
tar --exclude='node_modules' --exclude='.git' -czvf app.tar.gz .

# List contents without extracting (t=list)
tar -tzvf backup.tar.gz

# Extract archive (x=extract) into target folder (-C)
tar -xzvf backup.tar.gz -C /tmp/restore
```

---

## 7. Essential Companion Commands (`cut`, `sort`, `uniq`, `xargs`, `tail`)

| Command | Definition & Use Case | Quick Demo |
| :--- | :--- | :--- |
| **`cut`** | Slice specific columns/characters by delimiter | `cut -d: -f1 /etc/passwd` (get usernames) |
| **`sort`** | Sort lines alphabetically or numerically (`-n`, `-r` reverse) | `sort -nr sizes.txt` |
| **`uniq`** | Remove or count (`-c`) adjacent duplicate lines (use after `sort`) | `sort ips.txt \| uniq -c \| sort -nr` |
| **`xargs`** | Pass piped items as arguments to another command | `find . -name "*.tmp" \| xargs rm -f` |
| **`tail`** | View last N lines or follow live logs (`-f`) | `tail -n 50 -f /var/log/nginx/error.log` |
| **`wc`** | Count lines (`-l`), words (`-w`), or bytes (`-c`) | `wc -l /var/log/nginx/access.log` |

---

## 8. Real-World DevOps Combos (Pipelines `|`)

```bash
# 1. Top 10 IPs hitting your Nginx server
awk '{print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -nr | head -n 10

# 2. Find all 500/502/504 errors and count by URL path
awk '$9 ~ /^50/ {print $7, $9}' /var/log/nginx/access.log | sort | uniq -c | sort -nr

# 3. Search all .conf files for "server_name"
find /etc/nginx -type f -name "*.conf" | xargs grep -n "server_name"

# 4. Find logs older than 30 days and delete them safely
find /var/log/nginx -type f -name "*.gz" -mtime +30 -delete

# 5. Zip only .conf files found in current tree
find . -type f -name "*.conf" | zip configs.zip -@
```
## 9 Check previous Command success or failure
```bash
command 
if[ $? -eq 0]
then
echo "success"
else
echo "failure"
fi
```
## 10 command line arg

./script.sh var1 var2 var3

echo $1
echo $2
echo $3

## 11 reading user input

read -p "Enter your name: " name
echo 

