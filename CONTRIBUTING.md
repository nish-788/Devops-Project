# Contributing

Thanks for looking at this project. It's a learning project, so small and
clear contributions are the best kind.

## How to contribute

1. Fork the repo and create a branch: `git checkout -b fix/short-description`
2. Make one focused change — one bug fix, one doc fix, or one small module.
3. Run `terraform fmt -recursive` and `terraform validate` before you commit.
4. Open a pull request and explain what you changed and why, in 2–3 lines.

## Ground rules

- Don't commit secrets: no `terraform.tfvars`, no `.tfstate`, no `.pem` files.
- Don't open SSH to the world — `my_ip` must stay restricted to one IP.
- Keep the default VM size cheap (`Standard_B1s`) so anyone can try it on
  a free Azure account.
- Don't break the Quick Start in the README. If you change a step, update
  the README in the same PR.
