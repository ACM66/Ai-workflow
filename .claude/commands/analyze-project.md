Analyze the project at: $ARGUMENTS (if not specified, use the current working directory)

Follow these steps strictly:

## Step 1: Scan project structure

First, quickly scan the project's top-level structure to understand the directory layout, identify sub-modules/packages, and locate key config files (package.json, go.mod, pom.xml, Cargo.toml, etc.).

## Step 2: Parallel sub-module analysis

Based on the project structure identified in Step 1, launch **multiple Agent tools in parallel** (one per sub-module/major directory). Each agent should:

- Identify the module's purpose and responsibility
- List key files and entry points
- Map internal dependencies and external dependencies
- Summarize the tech stack used in that module
- Identify public APIs or interfaces exposed

**Important: Launch all sub-module agents in a single message to maximize parallelism.**

## Step 3: Code review agent

In parallel with Step 2, launch **one additional Agent** to perform a code review across the project, focusing on:

- Code quality issues and anti-patterns
- Potential bugs and error handling gaps
- Security concerns (hardcoded secrets, injection risks, etc.)
- Performance bottlenecks
- Test coverage assessment

## Step 4: Synthesis

After all agents complete, synthesize their findings into a structured report:

### Project Overview
- Project name, purpose, and tech stack
- Overall architecture diagram (text-based)

### Module Breakdown
| Module | Purpose | Tech Stack | Key Files |
|--------|---------|------------|-----------|
| ...    | ...     | ...        | ...       |

### Dependency Map
- Inter-module dependencies
- Key external dependencies

### Code Review Findings
- Critical issues (must fix)
- Warnings (should fix)
- Suggestions (nice to have)

### Summary
- Architecture style assessment
- Strengths and weaknesses
- Recommended areas to understand first for a new developer
