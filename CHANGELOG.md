## 1.0.0

- Initial version.

## 1.0.1

- Added basic tests

## 1.0.2

- Updated deps constraints

## 1.0.3

- **Fixed**: Multi-line `data` fields in SSE events are now correctly accumulated with newline separators instead of being overwritten
- **Added**: New test cases for multi-line data event parsing, JSON array parsing, and events with id/name
- **Updated**: SDK constraint to support Dart versions up to 5.0.0
- **Updated**: `watcher` dependency to version ^1.1.0 for compatibility with newer Dart SDKs