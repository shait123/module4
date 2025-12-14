SELinux Modes

Enforcing → Policy enforced, access denied if not allowed
Permissive → No blocking, only logs violations
Disabled → SELinux off (NOT recommended)

Commands
getenforce
setenforce 0        # permissive
setenforce 1        # enforcing
sestatus

Config (persistent)
/etc/selinux/config
SELINUX=enforcing|permissive|disabled

View Contexts
ls -Z
ps -Z
id -Z

Changing Contexts
Temporary Change (NOT persistent)
chcon -t httpd_sys_content_t /var/www/html/index.html

Restore Default Context
restorecon -v /var/www/html/index.html

SELinux Booleans
What are Booleans?

Runtime switches to enable/disable SELinux rules

Used to allow controlled behavior (e.g., network access)

List Booleans
getsebool -a

Check Specific Boolean
getsebool httpd_can_network_connect

Enable / Disable
setsebool httpd_can_network_connect on
setsebool httpd_can_network_connect off


SELinux Booleans
What are Booleans?

Runtime switches to enable/disable SELinux rules

Used to allow controlled behavior (e.g., network access)

List Booleans
getsebool -a

Check Specific Boolean
getsebool httpd_can_network_connect

Enable / Disable
setsebool httpd_can_network_connect on
setsebool httpd_can_network_connect off

Persistent Change
setsebool -P httpd_can_network_connect on
