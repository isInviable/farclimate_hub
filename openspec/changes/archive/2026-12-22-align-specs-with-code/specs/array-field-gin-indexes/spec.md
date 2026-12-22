## REMOVED Requirements

### Requirement: Setup script includes new SQL file

**Reason**: The indexes are now created in `02_tables.sql`, and the files it names no longer exist.
**Migration**: None. "GIN indexes exist on filterable array fields" still requires the indexes after setup.
