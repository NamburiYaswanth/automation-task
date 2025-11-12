#!/bin/bash
# add_users.sh - automatic user creation

INPUT_FILE=$1
LOG_FILE="/var/log/user_management.log"
PASSWORD_FILE="/var/secure/user_passwords.txt"

mkdir -p /var/secure
chmod 700 /var/secure
touch $LOG_FILE
chmod 600 $LOG_FILE
touch $PASSWORD_FILE
chmod 600 $PASSWORD_FILE

while IFS= read -r line; do
  [[ -z "$line" || "$line" =~ ^# ]] && continue
  username=$(echo $line | cut -d';' -f1 | xargs)
  groups=$(echo $line | cut -d';' -f2 | tr -d ' ')
  password=$(openssl rand -base64 9)

  if ! id "$username" &>/dev/null; then
    useradd -m -s /bin/bash "$username"
    echo "$username:$password" | chpasswd
    echo "$username:$password" >> "$PASSWORD_FILE"
    chmod 600 "$PASSWORD_FILE"
    for g in ${groups//,/ }; do
      getent group "$g" >/dev/null || groupadd "$g"
      usermod -aG "$g" "$username"
    done
    echo "Created user $username" | tee -a "$LOG_FILE"
  else
    echo "User $username already exists, skipping" | tee -a "$LOG_FILE"
  fi
done < "$INPUT_FILE"

