JAVA_HOME="/usr/lib/jvm/temurin-25-jdk-amd64"

for _secrets_file in "$HOME/.config/secrets/env" "$HOME/.config/secrets/$(basename "$PWD").env"; do
  [ -f "$_secrets_file" ] || continue

  set -a            # auto-export everything the file defines
  . "$_secrets_file"
  set +a

  # names only, never values
  _names=$(sed -nE 's/^[[:space:]]*(export[[:space:]]+)?([A-Za-z_][A-Za-z0-9_]*)=.*/\2/p' "$_secrets_file" | sort -u | paste -sd, - | sed 's/,/, /g')
  echo "Loaded $_secrets_file (${_names:-no variables})" >&2
  unset _names
done
unset _secrets_file

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
    export EDITOR='vim'
else
    export EDITOR='nvim'
fi
