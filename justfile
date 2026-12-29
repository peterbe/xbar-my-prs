# https://github.com/casey/just
# https://just.systems/

install:
    bun install

dev:
    bun run dev

build:
    bun run build

run: build
    out/my-prs

ship: build
    cp out/my-prs ~/Library/Application\ Support/xbar/plugins/my-prs.1m.bin

lint:
    bun lint

lintfix:
    bun run lint:fix

format:
    bun run format

upgrade:
    bun update --interactive --minimum-release-age=86400 && bun install
