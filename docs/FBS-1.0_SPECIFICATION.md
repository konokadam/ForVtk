# FBS-1.0 — Fortran Binding Standard

**Document status:** Consolidated normative **DRAFT — approval pending**  
**Revision:** 1.0-draft.2  
**Date:** 2026-12-01  
**Scope:** Fortran bindings for C and C++ libraries.  
**Language:** English normative clauses.

> **Governance warning:** This document consolidates previously accepted binding design principles and introduces explicitly labeled proposals. It must not be represented as an already ratified complete FBS-1.0 standard until the proposed clauses are reviewed and accepted. Existing verified ABI and behavior must not be broken solely to satisfy this draft.

## 1. Purpose and terminology

FBS-1.0 defines the public naming, semantic fidelity, API shape and binding-layer consistency expected of C/C++→Fortran interfaces. It distinguishes a binding of an original library from an optional Fortran-specific convenience API.

**MUST**, **MUST NOT**, **SHOULD**, **SHOULD NOT**, **MAY** are normative requirement keywords. A **native API** is an operation or type traceable to the source C/C++ library. A **helper API** is an added convenience. **Public** means visible to ordinary consumer Fortran code. **ABI** is the compiled C-interoperable interface. **Evidence** means reproducible source references and test output.

Each requirement carries a draft status: **[A]** = previously accepted general design principle; **[P]** = proposed normative wording requiring explicit approval. Generalizations of previously library-specific rules are marked [P].

## 2. Source fidelity and semantic identity

**FBS-NAM-001 [A]** Public native binding names MUST preserve source-library class, type, method and operation names as closely as the target language permits. Arbitrary project prefixes or semantic renaming MUST NOT be introduced.

**FBS-NAM-002 [A]** Public OOP type names MUST correspond to original class/type names; type-bound method names MUST match original method names as closely as feasible.

**FBS-NAM-003 [A]** The default public module name is the original class/type/namespace name with `_m` suffix, subject to documented collision handling.

**FBS-NAM-004 [A]** Public semantic identity MUST be retained. Native operations MUST NOT be silently renamed into unrelated operation names.

**FBS-NAM-005 [A]** Pure Fortran procedural API names follow the documented `for_` naming policy where that procedural API category is applicable. This rule does **not** require creation of procedural facades for OOP source libraries.

**FBS-NAM-006 [A]** Internal implementation identifiers MAY use `_impl`, `_helper`, `_bridge` and similar forms, but MUST remain private implementation details.

**FBS-NAM-007 [P]** When Fortran case insensitivity, keywords, overloaded signatures or symbol collisions prevent exact source naming, generators MUST record the original name, chosen adaptation, reason and affected signatures in a machine-readable exception register.

**FBS-NAM-008 [P]** Every generated public operation SHOULD carry an immutable origin identifier containing source class/namespace, method, full signature and source evidence; a public alias MUST NOT change that origin identifier.

## 3. Public API shape

**FBS-API-001 [A]** For source libraries with an object-oriented API, the public Fortran binding MUST expose an OOP public API. Parallel public procedural facades MUST NOT be added merely for convenience.

**FBS-API-002 [A]** For non-OOP source libraries, OOP and procedural public surfaces MAY coexist when they represent the same documented native operations and contracts.

**FBS-API-003 [A]** Original parameter order, meaning, overload intent, enum/constants, pipeline relationships and observable behavior MUST be preserved where representable. Language-required adaptations MUST be documented.

**FBS-API-004 [P]** Native operations MUST remain primary. Optional helper modules/procedures MUST be identified as additions and MUST NOT be the sole means of accessing an otherwise bindable native operation.

**FBS-API-005 [P]** Ordinary consumer code MUST NOT require direct manipulation of bridge handles, `c_ptr` or `iso_c_binding` when using the high-level native binding API.

**FBS-API-006 [P]** Generated public modules SHOULD use `private` by default and explicitly export the intended type, constants and methods. Low-level C interfaces MUST NOT leak through re-export by accident.

## 4. C/C++ bridge and Fortran interoperability

**FBS-ABI-001 [A]** Public C/C++ export names MUST preserve original library semantic naming. Fortran interoperable declarations MUST bind to the exact corresponding external symbol through `bind(C, name="...")`.

**FBS-ABI-002 [P]** Each bridge entry point MUST have a documented, machine-checkable signature contract covering argument order, `value` versus by-reference, C interoperable kinds, character encoding/length, return convention and nullability.

**FBS-ABI-003 [P]** A C++ exception MUST NOT cross a C ABI boundary. The bridge MUST translate errors into a documented status/error mechanism while maintaining resource safety.

**FBS-ABI-004 [P]** Build-time verification MUST compare declared `bind(C)` names with exported bridge definitions and detect missing or duplicate symbol mappings.

**FBS-ABI-005 [P]** Any ABI-breaking change MUST be identified, migration-documented and regression-tested; existing validated ABI symbols SHOULD be retained through a deliberate deprecation period.

## 5. Ownership, lifetime and assignment

**FBS-LIFE-001 [P]** A binding MUST preserve the source library’s reference-counting (where applicable), object ownership and lifetime semantics; it MUST NOT silently replace reference semantics with copies or incompatible ownership models.

**FBS-LIFE-002 [P]** Existing nonconforming legacy ABI symbols are migration candidates; inventory definitions, declarations and call sites before changing them. Preserve tested behavior until regression tests pass.

**FBS-LIFE-003 [P]** Each handle-returning operation MUST document whether the returned reference is owned, borrowed, newly created, retained or transferred; document the release action and null/stale behavior.

**FBS-LIFE-004 [P]** Fortran assignment, defined assignment, finalizers and inheritance MUST be tested together for double-release, leaked references, premature release, self-assignment and aliasing. Ownership-affecting copying MUST have an explicit contract.

**FBS-LIFE-005 [P]** Library-specific parent/child ownership and callback/thread-affinity rules MUST be documented and tested where applicable; one library's ownership model MUST NOT be generalized to another.

## 6. Types, precision, arrays and indexing

**FBS-TYPE-001 [P]** Public numeric types MUST be mapped to documented Fortran kinds, with explicit conversions and precision-loss behavior. Prefer a centralized public precision module over scattered literal kind numbers.

**FBS-TYPE-002 [P]** Array rank, shape, component/tuple order, storage ownership, contiguity and association (where applicable) MUST be documented for array-bearing APIs.

**FBS-TYPE-003 [P]** Source-library identifiers and indices MUST retain their original indexing semantics. Fortran array subscripts follow normal Fortran indexing. Helper array shapes, coordinate ordering and precision conversions MUST be documented.

**FBS-TYPE-004 [P]** A binding MUST NOT silently change the meaning of a C++ index, count, boolean, enum or pointer argument to fit a Fortran convention.

## 7. Helpers and provenance

**FBS-HELP-001 [P]** Binding-specific helper modules and procedures MUST use the binding library's name as a prefix (e.g., `ForVtk`) and include comments identifying them as non-native additions. Existing legacy helper names MAY be deprecated only after regression tests.

**FBS-HELP-002 [P]** Every helper SHOULD have a traceable origin, purpose and statement of whether it is a convenience wrapper or new functionality. Helper APIs MUST NOT be counted as native-method coverage.

**FBS-HELP-003 [P]** Generated artifacts SHOULD retain source header path, line, header hash, complete signature and callable identity when available; missing evidence MUST be represented as missing, not fabricated.

## 8. Error behavior and observable semantics

**FBS-ERR-001 [P]** Each public operation MUST document failure reporting, output validity on failure and whether state may have changed. Stale/null objects MUST be handled without undefined access.

**FBS-ERR-002 [P]** Status conventions MUST be documented and consistent within a binding. Invalid or stale objects MUST NOT dispatch unsafe native calls. Status codes MUST NOT be assumed to have universal meanings across libraries.

**FBS-ERR-003 [P]** Unsupported source operations and unsupported overloads MUST be identified explicitly; absence of a binding MUST NOT be reported as semantic coverage.

## 9. Generation, review and acceptance

**FBS-TEST-001 [P]** Every new binding or patch MUST be checked against source class/method/overload semantics, naming at all layers, ownership, error/data semantics, syntax, configuration, compilation, linking and runtime behavior. GUI features require visual verification.

**FBS-TEST-002 [P]** Each new binding SHOULD pass source-signature comparison, bridge symbol matching, Fortran compile/link, runtime success/failure cases and ownership tests where applicable. Test evidence MUST record commands, toolchain versions and outcomes.

**FBS-TEST-003 [P]** Compliance reports MUST distinguish `PASS`, `FAIL`, `REVIEW`, `NOT_APPLICABLE` and `NOT_TESTED`; heuristic pattern counts alone MUST NOT constitute compliance proof.

**FBS-TEST-004 [P]** Coverage MUST distinguish discovered native classes/methods, generated public bindings, compiled bindings, runtime-tested bindings and semantically validated bindings. Denominators and exclusions MUST be stated.

**FBS-TEST-005 [P]** A release candidate MUST NOT be called FBS-1.0 compliant while applicable normative FAIL/REVIEW items remain unresolved; exceptions require documented, approved waivers.

## 10. Versioning and exceptions

**FBS-GOV-001 [P]** This standard is versioned independently of binding implementations and generation tools. Changes to normative clauses require a dated decision record, rationale, compatibility impact and tests.

**FBS-GOV-002 [P]** Library-specific profiles MAY strengthen or specialize universal rules but MUST NOT silently contradict them. A conflict MUST be resolved in a documented ADR.

**FBS-GOV-003 [P]** Approved exceptions MUST record clause ID, affected API, technical necessity, alternative considered, ABI impact, tests and expiry/review conditions.

## 11. Normative-source traceability

The draft status markers distinguish previously accepted general principles from proposed normative wording. Supporting rationale and decision records SHOULD be maintained separately from this specification. A draft status marker does not establish independent verification or ratification.

## 12. Approval checklist (required before ratification)

- [ ] Confirm procedural `for_` policy boundaries and helper naming requirements.
- [ ] Review proposed ABI, error, ownership, type and governance clauses.
- [ ] Review normative wording for language interoperability and library independence.
- [ ] Validate representative object-oriented and non-object-oriented bindings against applicable clauses.
- [ ] Approve the normative standard and register exceptions.
- [ ] Set status to `Accepted` only after approval and corresponding verification checks exist.
