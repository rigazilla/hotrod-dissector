# HotRod Wireshark Dissector

A comprehensive Wireshark dissector for the Infinispan HotRod Protocol (versions 4.0 and 4.1), written in Lua.

![HotRod Dissector Screenshot](screenshot.png)

## Features

✅ **Near-Complete Protocol Coverage**
- **98% coverage** (124 of 127 operations implemented)
- **Request operations**: 56/60 (93%)
- **Response operations**: 68/67 (100%+)
- Variable-length integer encoding (vInt/vLong with ZigZag)
- MediaType parsing with human-readable predefined type names
- Request-response correlation with clickable frame links

✅ **Operation Support**
- **Basic Cache Operations**: GET, PUT, REMOVE, CONTAINS_KEY, GET_WITH_METADATA, REPLACE
- **Conditional Operations**: REPLACE_IF_UNMODIFIED, REMOVE_IF_UNMODIFIED (CAS)
- **Bulk Operations**: PUT_ALL, GET_ALL, BULK_GET, BULK_GET_KEYS
- **Utility Operations**: STATS, SIZE, CLEAR, PING
- **Iteration**: ITERATION_START, ITERATION_NEXT, ITERATION_END
- **Counters**: All counter operations (CREATE, GET, ADD_AND_GET, CAS, RESET, GET_NAMES, etc.)
- **Multimap**: GET, PUT, REMOVE, CONTAINS, SIZE operations
- **Streams**: GET_STREAM_* and PUT_STREAM_* (Protocol 4.1+)
- **Transactions**: XA transactions (PREPARE, COMMIT, ROLLBACK, FORGET_TX, FETCH_IN_DOUBT_TX)
- **Authentication**: SASL authentication (AUTH_MECH_LIST, AUTH)
- **Client Listeners**: ADD/REMOVE_CLIENT_LISTENER, ADD_BLOOM_FILTER_LISTENER, UPDATE_BLOOM_FILTER
- **Query & Script**: QUERY (Ickle queries), EXEC (server-side scripts)
- **Events**: CACHE_ENTRY_* events (CREATED, MODIFIED, REMOVED, EXPIRED), COUNTER_EVENT
- **Error Handling**: ERROR response with detailed error messages

✅ **User-Friendly Display**
- Length fields for all variable-length data
- Both hex and string representations for byte arrays
- Decoded vInt/vLong values shown in parentheses
- Topology change information
- Entry metadata (created time, lifespan, version, etc.)

✅ **Performance Optimized**
- Efficient parsing with early returns
- Module-level tables to avoid recreation
- Proper cleanup with `protocol.init()` to prevent memory leaks
- Heuristic dissector for auto-detection (can be disabled for large captures)

## Quick Start

### Installation

**Linux / macOS:**
```bash
mkdir -p ~/.local/lib/wireshark/plugins/
cp src/hotrod.lua ~/.local/lib/wireshark/plugins/
```

**Windows:**
```cmd
mkdir %APPDATA%\Wireshark\plugins
copy src\hotrod.lua %APPDATA%\Wireshark\plugins\
```

### Usage

1. Open Wireshark
2. Reload Lua plugins: **Ctrl+Shift+L** (or restart Wireshark)
3. Capture HotRod traffic on port 11222 (or any port with heuristic enabled)

## Display Filters

```
# Basic filtering
hotrod                                    # All HotRod packets
hotrod.magic == 0xa0                      # Requests only
hotrod.magic == 0xa1                      # Responses only

# Operations
hotrod.req.opcode == 0x01                 # PUT requests
hotrod.req.opcode == 0x03                 # GET requests
hotrod.req.opcode == 0x09                 # REPLACE_IF_UNMODIFIED (CAS)
hotrod.req.opcode == 0x1f                 # QUERY requests
hotrod.req.opcode == 0x2b                 # EXEC requests
hotrod.resp.opcode == 0x50                # ERROR responses

# Status codes
hotrod.resp.status == 0x00                # Success
hotrod.resp.status == 0x03                # Success with previous value
hotrod.resp.status >= 0x81                # Error status codes

# Authentication
hotrod.req.opcode == 0x21                 # AUTH_MECH_LIST
hotrod.req.opcode == 0x23                 # AUTH
hotrod.auth.mechanism == "PLAIN"          # SASL mechanism
hotrod.auth.completed == 1                # Auth completed

# Transactions
hotrod.req.opcode == 0x3d                 # COMMIT
hotrod.req.opcode == 0x3f                 # ROLLBACK
hotrod.tx.xa_return_code == 0             # XA_OK

# Listeners
hotrod.req.opcode == 0x25                 # ADD_CLIENT_LISTENER
hotrod.listener.event_interests & 0x01    # CREATED events
hotrod.listener.event_interests & 0x02    # MODIFIED events

# Streams
hotrod.resp.opcode == 0xe6                # GET_STREAM_NEXT
hotrod.stream.complete == 1               # Stream completed

# Other
hotrod.req.cache_name == "myCache"        # Filter by cache
hotrod.error.message contains "timeout"   # Error messages
hotrod.counter.names.count > 0            # Has counters
```

## Supported Protocols

- **Infinispan HotRod Protocol 4.0** (0x28 = 40 decimal)
  - Infinispan 14.0+
  - Key change: PUT/REPLACE/REMOVE responses include metadata
  
- **Infinispan HotRod Protocol 4.1** (0x29 = 41 decimal)
  - Infinispan 15.1+
  - Adds stream operations

**Note:** Response messages are correctly interpreted only for client intelligence HASH_DISTRIBUTION_AWARE (0x03) when topology changes are included.

## Requirements

- Wireshark 3.0+ or 4.0+
- Lua support (usually built-in)

## Architecture

The dissector is implemented in a single Lua file (~3,700 lines, 144 KB) with:
- **150+ ProtoFields** for comprehensive display
- **90+ parser functions** for different operations
- Variable-length integer readers (vInt, vLong, signed vInt with ZigZag)
- MediaType parser with 50+ predefined types
- Request-response correlation using message IDs
- Heuristic dissector for auto-detection on any TCP port

## Performance

The dissector is optimized for performance:
- ✅ Works well with small-medium captures (< 10,000 packets)
- ⚠️ May slow down plugin reload on very large captures (> 100,000 packets)
- 💡 Heuristic dissector can be disabled for large captures

## License

This project is licensed under the Apache License 2.0 - see [LICENSE](LICENSE) file for details.

## Acknowledgments

- [Infinispan Project](https://infinispan.org/) - For the HotRod protocol
- [Wireshark](https://www.wireshark.org/) - For the amazing packet analyzer
- [Kaitai Struct](https://kaitai.io/) - For protocol schema definitions

## Links

- 🌐 **Infinispan**: https://infinispan.org/
- 📚 **HotRod Protocol Spec**: https://infinispan.org/docs/stable/titles/hotrod_protocol/hotrod_protocol.html
- 🐛 **Issue Tracker**: https://github.com/rigazilla/hotrod-dissector/issues
- 💬 **Discussions**: https://github.com/rigazilla/hotrod-dissector/discussions

---

**Made with ❤️ for the Infinispan community**
