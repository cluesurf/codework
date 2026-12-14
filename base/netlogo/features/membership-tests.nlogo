to-report is-allowed-role [ role ]
  report member? role ["admin" "editor" "viewer"]
end

to-report demo-roles
  report (list (is-allowed-role "admin") (is-allowed-role "guest"))
end
