#\i/bin/zsh
echo "=== Health Check ==="

echo "Date: $(date) , Hostname: $(hostname)"

echo "Uptime: $(uptime)"

echo "=== DISK USUAGE ==="

df -h

echo "=== DISK Space Warning === (>80%) ==="

df -h | awk 'NR>1 {
	usage = $5
	gsub("%","",usage)
	if(usage > 80){
		print " ⚠️  Warning: " $6 " is "usage "%full"
	}
}'

echo "==== Memory Usage ===="

top -l 1 | grep PhysMem

ps aux | sort -nr -k 4 | head -6
