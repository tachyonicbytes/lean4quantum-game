SHELL := /bin/bash

GAME_DIR := game

.PHONY: build update check smoke smoke-stdio serve clean test-release package

build:
	cd $(GAME_DIR) && lake build

update:
	cd $(GAME_DIR) && lake update -R --keep-toolchain

check:
	cd $(GAME_DIR) && lake build --no-build
	cd $(GAME_DIR) && lake build --no-build GameServer
	python3 scripts/check-game.py

smoke:
	python3 scripts/smoke-server.py

smoke-stdio:
	python3 scripts/smoke-server.py --stdio

test-release:
	python3 scripts/test-release.py

package:
	python3 scripts/package-game.py

serve:
	bash .devcontainer/run-server.sh

clean:
	rm -rf $(GAME_DIR)/.lake $(GAME_DIR)/lake-packages
	@echo "Removed Lean build artifacts; dependencies will be re-resolved on the next build."
