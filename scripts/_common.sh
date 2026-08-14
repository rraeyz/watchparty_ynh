#!/bin/bash
#=================================================
# WRITE THE .env FILE
#=================================================
# Firebase credentials are JSON blobs containing '@' and '/', which break
# YunoHost's sed-based ynh_replace_vars. So the template handles the simple
# values and this helper appends the JSON ones verbatim with printf.
watchparty_write_env() {
    ynh_add_config --template="env" --destination="$install_dir/.env"

    printf 'VITE_FIREBASE_CONFIG=%s\n' "${firebase_config:-}" \
        >> "$install_dir/.env"
    printf 'FIREBASE_ADMIN_SDK_CONFIG=%s\n' "${firebase_admin_config:-}" \
        >> "$install_dir/.env"

    chmod 400 "$install_dir/.env"
    chown root:root "$install_dir/.env"
}
