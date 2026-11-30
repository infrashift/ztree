package whac

// Allowlist entries for false positives: test fixtures and documented examples.
// Rotate a real secret. Do not allowlist it.

allowlist: fingerprints: "whac1:2b7c9dc45e08997d5b5d08e74291e24c67b631a01391bd7d2f4de8c06e01c13f": "Lexer field token_start_position is set from current_position in src/lexer.zig; parser state, not a secret"

allowlist: fingerprints: "whac1:fa8d1f2f85e08636fb855d64bd3af1513053d4e7b90337177d2de6cc8d8cb607": "Lexer field token_end_position is set from undefined_length in src/lexer.zig; parser state, not a secret"

allowlist: fingerprints: "whac1:3c42c5d11a4c64f85245246c4c280d0f143868050f5d2679b046bd4380d76205": "Lexer field token_start_position is set from token_end_position in src/lexer.zig; parser state, not a secret"

allowlist: fingerprints: "whac1:796a7aedd6c17276c575e9882c248c230bc1b5401bef2608b6abd27b6da01d06": "external_token is set from stack.lastExternalToken(...) in src/parser.zig; parser state, not a secret"
