# Contributing to HotRod Wireshark Dissector

Thank you for your interest in contributing!

## How to Contribute

### Reporting Bugs

1. Check [existing issues](https://github.com/rigazilla/hotrod-dissector/issues)
2. Create a new issue with:
   - Wireshark version
   - Operating system
   - Steps to reproduce
   - Sample pcap file (if possible)
   - Error messages or unexpected behavior

### Suggesting Features

1. Check if the feature is already requested
2. Create an issue with:
   - Use case description
   - Expected behavior
   - Protocol specification reference (if applicable)

### Code Contributions

#### Development Setup

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/YOUR-USERNAME/hotrod-dissector.git
   ```
3. Create a branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```

#### Coding Standards

- **Indentation**: 4 spaces (no tabs)
- **Line length**: 100 characters max
- **Comments**: Explain "why", not "what"
- **Functions**: One responsibility per function
- **Naming**: 
  - Functions: `snake_case`
  - Variables: `snake_case`
  - Constants: `UPPER_CASE`
  - Tables: `snake_case`

#### Code Structure

```lua
-- Module-level constants and tables at top
local CONSTANT_VALUE = 123

-- Helper functions in middle
function helper_function(param)
    -- Implementation
end

-- Main dissector functions at bottom
function hotrod_protocol.dissector(tvb, pinfo, tree)
    -- Implementation
end
```

#### Adding New Operations

1. Define ProtoFields in the fields section
2. Add operation to request/response opcodes table
3. Implement parser function following existing patterns
4. Register parser in main dissector switch statement
5. Add tests
6. Update documentation

**Example:**
```lua
-- 1. Define fields
local f_my_field = ProtoField.uint32("hotrod.my_field", "My Field", base.DEC)

-- 2. Add to opcodes (if new operation)
local request_opcodes = {
    -- ...existing...
    [0xXX] = "MY_OPERATION",
}

-- 3. Implement parser
function parse_my_operation_request(tvb, offset, tree)
    local value, len = read_vint(tvb, offset)
    if value == nil then
        return offset
    end
    local item = tree:add(f_my_field, tvb(offset, len))
    item:append_text(string.format(" (%d)", value))
    offset = offset + len
    return offset
end

-- 4. Register in dissector
elseif header_info.opcode == 0xXX then
    offset = parse_my_operation_request(tvb, offset, subtree)
```

#### Testing

1. Test with sample pcap files
2. Verify all fields display correctly
3. Check for Lua errors in console
4. Test plugin reload (Ctrl+Shift+L)
5. Validate with both protocol 4.0 and 4.1 captures

#### Submitting Pull Requests

1. Ensure your code follows coding standards
2. Add tests for new functionality
3. Update documentation
4. Update CHANGELOG.md
5. Commit with descriptive messages:
   ```
   Add support for STREAM operations
   
   - Implement GET_STREAM_START/NEXT/END parsers
   - Add stream_id, batch_size, complete fields
   - Update documentation with stream examples
   ```
6. Push to your fork
7. Create Pull Request with:
   - Clear description of changes
   - Reference to related issues
   - Before/after screenshots (if UI changes)

#### Code Review

- Be open to feedback
- Respond to comments
- Make requested changes
- Update PR as needed

## Development Resources

- [Wireshark Lua API](https://www.wireshark.org/docs/wsdg_html_chunked/lua_module_Pinfo.html)
- [HotRod Protocol Spec](https://infinispan.org/docs/stable/titles/hotrod_protocol/hotrod_protocol.html)
- [Kaitai Struct](https://kaitai.io/)

## Questions?

Open an issue or start a discussion!
