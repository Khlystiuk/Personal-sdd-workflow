# API-NNNN — <Interface Name>

**Status:** active | stale | deprecated
**Source of truth:** `path/to/module.py` — this document describes that
code and is wrong if they disagree.

## Overview [API-NNNN-S1]
What this interface is for and who calls it.

## Authentication [API-NNNN-S2]
How a caller authenticates. Name the mechanism and the config key — never
include a real credential, token, or connection string.

## Versioning and compatibility [API-NNNN-S3]
What callers may rely on, and how breaking changes are handled.

## Operations [API-NNNN-S4]
This is the repeatable section and it is last on purpose: each further
operation takes the next unused ID (`S6`, `S7`, …) and nothing below it
has to be renumbered.

### <operation name> [API-NNNN-S5]
**Signature or endpoint:** exact, copied from the code.
**Parameters:** name, type, required, meaning.
**Returns:** type and shape.
**Errors:** each error this can raise or return, and when.
**Example:** one minimal working call.
