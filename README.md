# HotRod Wireshark Dissector

A comprehensive Wireshark dissector for the Infinispan HotRod Protocol (versions 4.0 and 4.1), written in Lua.

## Features

✅ **Complete Protocol Coverage**
- 54 operations across 6 categories (Cache, Counter, Multimap, Stream, Transaction, Events)
- Variable-length integer encoding (vInt/vLong with ZigZag)
- MediaType parsing with human-readable predefined type names
- Request-response correlation with clickable frame links

✅ **Operation Support**
- **Cache Operations**: GET, PUT, REMOVE, CONTAINS_KEY, GET_WITH_METADATA, etc.
- **Bulk Operations**: PUT_ALL, GET_ALL, BULK_GET, BULK_GET_KEYS
- **Utility Operations**: STATS, SIZE, CLEAR
- **Iteration**: ITERATION_START, ITERATION_NEXT, ITERATION_END
- **Counters**: All 11 counter operations (CREATE, GET, ADD_AND_GET, CAS, etc.)
- **Multimap**: GET, PUT, REMOVE, CONTAINS operations
- **Streams**: GET_STREAM_*/PUT_STREAM_* (Protocol 4.1+)
- **Transactions**: COMMIT, ROLLBACK, PREPARE_V2, FORGET_TX, FETCH_IN_DOUBT_TX
- **Events**: CACHE_ENTRY_* events, COUNTER_EVENT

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

For detailed installation instructions, see [Installation Guide](docs/INSTALLATION.md).

## Display Filters

```
# All HotRod packets
hotrod

# Filter by request/response
hotrod.magic == 0xa0            # Requests only
hotrod.magic == 0xa1            # Responses only

# Filter by operation
hotrod.req.opcode == 0x01       # PUT requests
hotrod.req.opcode == 0x03       # GET requests
hotrod.resp.opcode == 0x02      # PUT responses

# Filter by status
hotrod.resp.status == 0x00      # Success
hotrod.resp.status == 0x03      # Success with previous value

# Filter by protocol version
hotrod.req.version == 40        # Protocol 4.0
hotrod.req.version == 41        # Protocol 4.1

# Filter by cache name
hotrod.req.cache_name == "myCache"

# Filter by media type
hotrod.media_type.predefined_id == 12    # application/x-protostream
```

See [User Guide](docs/USER_GUIDE.md) for more examples.

## Supported Protocols

- **Infinispan HotRod Protocol 4.0** (0x28 = 40 decimal)
  - Infinispan 14.0+
  - Key change: PUT/REPLACE/REMOVE responses include metadata
  
- **Infinispan HotRod Protocol 4.1** (0x29 = 41 decimal)
  - Infinispan 15.1+
  - Adds stream operations

## Requirements

- Wireshark 3.0+ or 4.0+
- Lua support (usually built-in)

## Documentation

- 📖 [Installation Guide](docs/INSTALLATION.md) - Platform-specific installation
- 📘 [User Guide](docs/USER_GUIDE.md) - Usage examples and filters
- 🔧 [Developer Guide](docs/DEVELOPER_GUIDE.md) - For contributors
- 📋 [Protocol Reference](docs/PROTOCOL_REFERENCE.md) - Protocol details
- 🐛 [Troubleshooting](docs/TROUBLESHOOTING.md) - Common issues

## Architecture

The dissector is implemented in a single Lua file (~2900 lines) with:
- Variable-length integer readers (vInt, vLong, signed vInt)
- MediaType parser (predefined and custom types)
- 54 operation parsers
- Request-response correlation using frame numbers
- Heuristic dissector for auto-detection

See [Developer Guide](docs/DEVELOPER_GUIDE.md) for architecture details.

## Performance

The dissector is optimized for performance:
- ✅ Works well with small-medium captures (< 10,000 packets)
- ⚠️ May slow down plugin reload on very large captures (> 100,000 packets)
- 💡 Heuristic dissector can be disabled for large captures (see [Installation Guide](docs/INSTALLATION.md))

## Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) for:
- How to report bugs
- How to suggest features
- Coding standards
- Pull request process

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history.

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

## Support

- **Bug Reports**: [GitHub Issues](https://github.com/rigazilla/hotrod-dissector/issues)
- **Questions**: [GitHub Discussions](https://github.com/rigazilla/hotrod-dissector/discussions)
- **Infinispan Community**: [Infinispan Zulip](https://infinispan.zulipchat.com/)

## Roadmap

**Current (v1.x)**
- ✅ Full protocol 4.0/4.1 support
- ✅ All operation types
- ✅ Performance optimizations

**Future (v2.x)**
- Protocol 4.2+ support (when released)
- Enhanced statistics and analytics
- Protocol version auto-detection improvements

**Long-term**
- C dissector for maximum performance
- Integration with Infinispan monitoring tools

---

**Made with ❤️ for the Infinispan community**
