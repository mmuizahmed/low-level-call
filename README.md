# Low-level call()

Contract A calls Contract B using low-level `call()`.
It checks the success flag and decodes the returned data.
If B reverts, success is false but A does not revert.

Run tests: `forge test`
