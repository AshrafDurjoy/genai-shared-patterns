# Repo Architect

Trigger: "architect this repo", "generate CONTEXT.md", "document this project"

## Process
1. Scan: glob .tf/.py/.yaml/.md, parse dependency files (terrafile.yaml, package.json, go.mod), parse .github/workflows
2. Git: `git log --oneline -20`, `git log --grep="decision\|why\|because"`
3. Generate fenced sections: overview, structure, upstream-dependencies, downstream-consumers, key-decisions, operations, updated
4. Update CONTEXT-MAP.md with discovered relationships

## Fenced Regeneration
- Sections wrapped in `<!-- AUTO-GENERATED: name -->` / `<!-- /AUTO-GENERATED: name -->`
- On update: regenerate ONLY fenced sections, preserve everything outside fences exactly
- On new: write all sections with fences
- Dry-run by default, `--apply` to write

## Constraints
- Never delete content outside fences
- Never modify source code files (documentation-only skill)
- If no dependency file found, infer deps from module sources
