---
name: git-commit-helper
description: Enforce conventional commit message format when committing code
globs: ["**/*"]
---

When the user asks to commit code or create a git commit, follow the Conventional Commits specification:

## Commit Message Format

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

## Types

- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation only changes
- `style`: Formatting, missing semi colons, etc (no code change)
- `refactor`: Code change that neither fixes a bug nor adds a feature
- `perf`: Performance improvement
- `test`: Adding or updating tests
- `chore`: Build process, dependency updates, or auxiliary tool changes
- `ci`: CI/CD configuration changes

## Rules

1. Analyze the staged changes to determine the correct type
2. Identify the scope from the changed files (e.g., module name, component name)
3. Write a concise description in imperative mood ("add" not "added")
4. If changes span multiple types, use the most significant one
5. Add breaking change footer `BREAKING CHANGE:` if applicable
6. After drafting the message, validate it with: `bash ${CLAUDE_SKILL_DIR}/scripts/check-commit.sh "<message>"`

## References

- For good commit message examples, see [examples/good-commits.md](examples/good-commits.md)
