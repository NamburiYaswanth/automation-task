 User Management Automation Script

This Bash script (`add_users.sh`) automates the process of creating multiple user accounts on a Linux system. 
It reads user data from an input file, creates users, assigns them to groups, generates random passwords, and logs all actions securely. 
The script is useful for system administrators managing onboarding or bulk account setups.

It takes one argument — the input file containing usernames and group names in the format `username;group1,group2,group3`.
Empty lines and comments starting with `#` are ignored. For each user, it checks if the account exists, and if not, it creates it, generates a password using `openssl`, and assigns the user to the mentioned groups.
Newly created passwords are stored in `/var/secure/user_passwords.txt`, and all activities are logged in `/var/log/user_management.log`.

The script ensures strong security by setting appropriate permissions for directories and files. `/var/secure` stores sensitive data with restricted access (700), and both log and password files have permissions set to 600.
This prevents unauthorized users from viewing or modifying critical information.

To run the script, give it execute permission using `chmod +x add_users.sh` and then execute with `sudo ./add_users.sh users.txt`. Running with `sudo` is required since user and group management need administrative privileges.

Each created user will have a home directory and the Bash shell by default. If the mentioned groups do not exist, the script automatically creates them and assigns the user. Any existing users are skipped with a log entry indicating they already exist.

This automation helps administrators efficiently manage users without manual intervention, reduces errors, and maintains a consistent record of all user creation activities. 
Passwords should be handled carefully, and it’s recommended to rotate or delete the stored password file after use for security purposes.


