format_value() {
  local kind=$1
  local value=$2
  case "$kind" in
    (json) source "./json.zsh" ;;
    (yaml) source "./yaml.zsh" ;;
  esac
  render "$value"
}

# Resolves and loads ./json.zsh only when kind is "json"
format_value "json" "Ada"
