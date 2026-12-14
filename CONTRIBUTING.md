# Contributing

A useful report includes the cell name, tool version, exact input values, expected geometry and measured bounding box or terminal discrepancy. Replace local names with generic identifiers. Keep process files, design databases, logs and private mappings out of public reports.

## Review checklist

1. Use a unique function prefix and versioned cell name. Preserve old installers when changing names. Avoid modifying a cell already deployed in another library.
2. Compare CDF defaults, parameter constraints, callback behavior and direct instantiation. Exercise the nominal geometry and at least two relevant values. Check pins, net names, layer placement, via landings and evaluation errors.
3. Use the [install and smoke commands](README.md) from a new session. Rerun legacy checks with `rfpInstallAll` and, after restart, `rfpSmoke`. For mapped cells use [private configuration](VIA_MAPPING.md).
4. In a pull request, include the compared values, changed measurements and an explanation for every baseline change. Update the reference, migration guide and changelog. Keep geometry regression and process sign-off results separate.
