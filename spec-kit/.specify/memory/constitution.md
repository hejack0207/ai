<!--
Sync Impact Report:
- Version change: NEW → 1.0.0
- Modified principles: N/A (initial constitution)
- Added sections: All sections (initial creation)
- Removed sections: N/A
- Templates requiring updates:
  ✅ spec-template.md - verified alignment (user stories, requirements, success criteria)
  ✅ plan-template.md - verified alignment (constitution check section present)
  ✅ tasks-template.md - verified alignment (test-first, user story organization)
  ✅ checklist-template.md - verified alignment
  ✅ agent-file-template.md - verified alignment
- Follow-up TODOs: None
-->

# Spec Kit Constitution

## Core Principles

### I. Specification-First Development

Every feature MUST begin with a complete specification before any implementation:

- Specifications MUST include prioritized user stories (P1, P2, P3...)
- Each user story MUST be independently testable and deliverable
- Requirements MUST be captured as functional requirements with FR-XXX identifiers
- Success criteria MUST be measurable and technology-agnostic
- No implementation code may be written until the specification is approved

**Rationale**: Specifications ensure shared understanding, prevent scope creep, and enable independent delivery of valuable increments.

### II. User Story Independence

User stories MUST be structured to enable independent implementation, testing, and deployment:

- Each user story MUST have a clear priority (P1 = highest)
- Stories MUST NOT have hard dependencies on each other (except shared foundational infrastructure)
- Each story MUST be testable as a standalone MVP
- Implementation tasks MUST be organized by user story

**Rationale**: Independent stories enable incremental delivery, parallel development, and faster value realization.

### III. Design Before Implementation

Implementation planning MUST precede task generation:

- Technical context MUST be documented (language, dependencies, storage, testing)
- Project structure MUST be defined and justified
- Constitution compliance MUST be verified with documented gates
- Research and data models MUST be completed before tasks are defined

**Rationale**: Design artifacts prevent architectural churn and ensure implementation aligns with project constraints.

### IV. Task Traceability

Every implementation task MUST be traceable to a user story and specification element:

- Tasks MUST be grouped by user story phase
- Each task MUST include the user story identifier (e.g., [US1], [US2])
- Task format MUST include parallelization indicators ([P])
- File paths MUST be explicit in task descriptions

**Rationale**: Traceability ensures every line of code delivers user value and enables impact analysis.

### V. Test-When-Requested

Tests are included ONLY when explicitly requested in the feature specification:

- Tests are OPTIONAL - not mandatory by default
- When requested, tests MUST be written before implementation (TDD)
- Contract tests validate interface contracts
- Integration tests verify user journeys
- Unit tests cover specific components as needed

**Rationale**: Not all projects require comprehensive testing. This principle respects project context while maintaining quality when tests are needed.

## Quality Standards

### Measurable Outcomes

All features MUST define success criteria that are:

- Observable and measurable (not subjective)
- Technology-agnostic
- Verifiable through user testing or metrics
- Aligned with business value

### Complexity Justification

Any deviation from simplicity MUST be documented:

- Constitution violations MUST be justified in the Complexity Tracking table
- Alternatives considered MUST be documented
- Rejection reasons MUST be explicit

### Documentation Hygiene

All feature artifacts MUST follow template conventions:

- Use provided templates without modification to structure
- Fill all ACTION REQUIRED sections
- Remove placeholder comments after completion
- Maintain cross-references between artifacts

## Governance

### Amendment Process

Constitution amendments require:

1. Documented rationale for the change
2. Impact analysis across all templates
3. Version bump following semantic versioning
4. Sync report documenting changes

### Versioning Policy

- MAJOR: Backward-incompatible changes to principles or removal of sections
- MINOR: Addition of new principles or sections
- PATCH: Clarifications, wording improvements, non-semantic changes

### Compliance Verification

- All plan.md files MUST include a Constitution Check section
- Gates defined in constitution MUST block implementation if failed
- Complexity violations MUST be justified or rejected

**Version**: 1.0.0 | **Ratified**: 2025-12-27 | **Last Amended**: 2025-12-27
