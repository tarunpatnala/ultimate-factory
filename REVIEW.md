# Review rules

- A failure that breaks users is Important. Say so.
- Every claim needs a file and line as evidence.
- Skip what CI already checks, lockfiles and generated files.
- Five nits at most.

## What failure means here

- A path that writes to GitHub without `--apply`, or merges without a person.
- Repository code that runs without `ctx.codeEnv`, or without a policy re-check after it.
- A policy rule that lives only in a prompt, or a policy change with no test of the violation.
- Secrets in logs or run records.
- A `template/` change that breaks repositories where it is already installed.
