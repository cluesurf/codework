# Ansible

Ansible is an agentless YAML automation language combining ordered idempotent task lists with Jinja2 expression evaluation and built-in modules.

## Implementation notes

- Runs locally without SSH or remote inventory via `ansible-playbook -i localhost, -c local` with `gather_facts: false`.
- Reusable task definitions live in `code.yaml`, while `test.yaml` loads them with `ansible.builtin.include_tasks` and checks outcomes using `ansible.builtin.assert`.
- Service defaults and environment overrides compose with Ansible's recursive `combine` filter.
- Policy validation and the 3-stage build DAG evaluate pure facts and stage graphs with deterministic ordering checks.

## Trade-offs

- Readable task lists and built-in assertions make local testing and server rollouts straightforward.
- Embedding complex data transformations inside Jinja2 YAML strings grows verbose and lacks static type checking.
