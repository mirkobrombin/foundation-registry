# Foundation API Reference

## Package `ed25519`

### Functions

#### `Sha512`

Computes the SHA-512 digest of data.

```foundation
fn Sha512(data Bytes) own Bytes
```

#### `Verify`

Reports whether signature is a valid Ed25519 signature of message under
the thirty-two byte public key.

```foundation
fn Verify(key Bytes, message Bytes, signature Bytes) bool
```
