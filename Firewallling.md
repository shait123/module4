firewalld is a dynamic, zone-based firewall where zones define trust, services and ports allow traffic, rich rules handle complex logic, and port forwarding uses NAT to redirect traffic.

Service Management
systemctl start firewalld
systemctl enable firewalld
systemctl status firewalld
systemctl restart firewalld

🔹 Zone Commands
firewall-cmd --get-zones
firewall-cmd --get-default-zone
firewall-cmd --set-default-zone=public
firewall-cmd --zone=public --list-all
firewall-cmd --get-active-zones
firewall-cmd --zone=public --add-interface=eth0
firewall-cmd --zone=public --remove-interface=eth0
firewall-cmd --zone=public --add-source=192.168.1.0/24
firewall-cmd --zone=public --remove-source=192.168.1.0/24

🔹 Services
firewall-cmd --get-services
firewall-cmd --zone=public --list-services
firewall-cmd --zone=public --add-service=http
firewall-cmd --zone=public --remove-service=http
firewall-cmd --zone=public --add-service=https --permanent

🔹 Ports
firewall-cmd --zone=public --list-ports
firewall-cmd --zone=public --add-port=8080/tcp
firewall-cmd --zone=public --remove-port=8080/tcp
firewall-cmd --zone=public --add-port=5000-5010/tcp --permanent

🔹 Rich Rules
# Allow SSH from single IP
firewall-cmd --add-rich-rule='rule family="ipv4" source address="192.168.1.10" service name="ssh" accept'

# Block IP (silent)
firewall-cmd --add-rich-rule='rule family="ipv4" source address="10.0.0.5" drop'

# Reject traffic with ICMP
firewall-cmd --add-rich-rule='rule family="ipv4" source address="10.0.0.6" reject'

# Allow HTTP with logging
firewall-cmd --add-rich-rule='rule service name="http" log prefix="HTTP_LOG" accept'

# Rate limit SSH
firewall-cmd --add-rich-rule='rule service name="ssh" limit value="5/m" accept'

🔹 Remove Rich Rules
firewall-cmd --remove-rich-rule='rule family="ipv4" source address="10.0.0.5" drop'

🔹 Port Forwarding
# Forward 80 → 8080 (local)
firewall-cmd --zone=public --add-forward-port=port=80:proto=tcp:toport=8080

# Forward 80 → 192.168.1.100:8080
firewall-cmd --zone=public --add-forward-port=port=80:proto=tcp:toaddr=192.168.1.100:toport=8080

🔹 Masquerading (NAT)
firewall-cmd --zone=public --add-masquerade
firewall-cmd --zone=public --remove-masquerade

🔹 Runtime vs Permanent
firewall-cmd --runtime-to-permanent
firewall-cmd --reload

🔹 Verification & Debug
firewall-cmd --list-all
firewall-cmd --list-all-zones
firewall-cmd --query-service=http
firewall-cmd --query-port=8080/tcp
firewall-cmd --query-masquerade

🔹 Panic Mode
firewall-cmd --panic-on
firewall-cmd --panic-off

🔹 Reset firewalld
firewall-cmd --complete-reload
