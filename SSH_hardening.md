SSH hardening involves using key-based authentication, disabling password and root login, restricting users, changing ports, and validating configurations to prevent brute-force and unauthorized access.

Generate SSH Key (Client)
ssh-keygen -t ed25519 -C "user@host"
# or (older systems)
ssh-keygen -t rsa -b 4096


Keys created:

~/.ssh/id_ed25519      (private)
~/.ssh/id_ed25519.pub  (public)

Copy Public Key to Server
ssh-copy-id user@server_ip


Manual method:

mkdir -p ~/.ssh
chmod 700 ~/.ssh
echo "PUBLIC_KEY" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

Test Passwordless Login
ssh user@server_ip
