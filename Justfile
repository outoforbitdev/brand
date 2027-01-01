# Bootstrap: one-time repository initialization.
bootstrap: install
    pre-commit install

# Install the exact dependency versions from the lockfile.
install:
    npm ci

# Run unit tests.
test:
    node --test

# Lint the codebase.
lint:
    npx eslint .

# Lint the codebase and fix what can be fixed automatically.
lint-write:
    npx eslint . --fix

# Build all brand assets.
build *args:
    node scripts/build.js {{args}}

# Verify committed assets are up to date.
build-check:
    node scripts/build.js --check

# Gate: full verification.
gate: lint test build-check
