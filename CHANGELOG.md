# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
### Changed
### Deprecated
### Removed
### Fixed
### Security

## [1.0.0] - 2026-05-08

### Added
- Initial release with full HotRod protocol 4.0+ support
- 54 operation parsers across 6 categories
- Request-response correlation with clickable frame links
- MediaType parsing with predefined type names
- Topology change detection
- Heuristic dissector for auto-detection
- Complete documentation and examples
- Kaitai Struct schemas for protocol 4.0 and 3.0

### Features
- **Cache operations**: GET, PUT, REMOVE, CONTAINS_KEY, GET_WITH_METADATA, PUT_IF_ABSENT, REPLACE, REPLACE_IF_UNMODIFIED, GET_WITH_VERSION, GET_OR_DEFAULT
- **Bulk operations**: PUT_ALL, GET_ALL, BULK_GET, BULK_GET_KEYS
- **Utility operations**: STATS, SIZE, CLEAR, PING
- **Iteration operations**: ITERATION_START, ITERATION_NEXT, ITERATION_END
- **Counter operations**: All 11 counter operations (COUNTER_CREATE, COUNTER_GET_CONFIGURATION, COUNTER_IS_DEFINED, COUNTER_ADD_AND_GET, COUNTER_RESET, COUNTER_GET, COUNTER_CAS, COUNTER_ADD_LISTENER, COUNTER_REMOVE_LISTENER, COUNTER_REMOVE, COUNTER_GET_NAMES)
- **Multimap operations**: GET_MULTIMAP, GET_MULTIMAP_WITH_METADATA, PUT_MULTIMAP, REMOVE_KEY_MULTIMAP, REMOVE_ENTRY_MULTIMAP, SIZE_MULTIMAP, CONTAINS_ENTRY_MULTIMAP, CONTAINS_KEY_MULTIMAP, CONTAINS_VALUE_MULTIMAP
- **Stream operations**: GET_STREAM_START, GET_STREAM_NEXT, GET_STREAM_END, PUT_STREAM_START, PUT_STREAM_NEXT, PUT_STREAM_END
- **Transaction operations**: COMMIT, ROLLBACK, PREPARE_V2, FORGET_TX, FETCH_TX_RECOVERY, FETCH_IN_DOUBT_TX
- **Event operations**: ADD_CLIENT_LISTENER, REMOVE_CLIENT_LISTENER, CACHE_ENTRY_CREATED_EVENT, CACHE_ENTRY_MODIFIED_EVENT, CACHE_ENTRY_REMOVED_EVENT, CACHE_ENTRY_EXPIRED_EVENT, COUNTER_EVENT
- **Query operations**: QUERY, ADD_FILTER_LISTENER, UPDATE_LISTENER, EXEC

### Technical Details
- Variable-length integer encoding support (vInt/vLong with ZigZag decoding)
- Both hex and string representations for byte arrays
- Length fields for all variable-length data
- Performance optimizations with module-level tables
- Memory leak prevention with proper cleanup

[Unreleased]: https://github.com/rigazilla/hotrod-dissector/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/rigazilla/hotrod-dissector/releases/tag/v1.0.0
