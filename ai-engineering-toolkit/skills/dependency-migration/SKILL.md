---
name: dependency-migration
description: Plan and validate dependency vulnerability migrations with breaking-change checks.
---
# Procedure
1. Establish affected package, vulnerable range and fixed version from authoritative advisories.
2. Inspect direct and transitive references per repository.
3. Produce migration plan and compatibility risks before changes.
4. Migrate one repository at a time after authorization; build and test.
5. Persist evidence, unresolved risks and blocked repositories.
Never change public contracts silently or mark a migration complete solely because compilation succeeds.
