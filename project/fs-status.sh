fu=$(df -h | awk '$1 == "/dev/sda1" {print $5}' | tr -d %)
if [[ $fu -gt 60 ]]
then
	echo "overload"
else
	echo "all ok "
fi

