# Quality gates and builds. `make check` runs everything that needs no
# simulator; `make test` builds the watch app and runs its user interface
# tests on a watch simulator.

VIEWER_REPO ?= https://github.com/renanleonellocastro/Tennis.git
VIEWER_REF ?= 1d982e9c1fdea54b524f74952cb5be92f5cc1a8a
VIEWER_CLONE = .build/viewer-$(VIEWER_REF)
VIEWER_DIR ?= $(VIEWER_CLONE)/viewer
WATCH ?= $(shell scripts/watch_simulator.sh)
CODECOV = .build/out/Products/Debug/codecov/Tennis.json
MEASURED = TennisCore TennisShare TennisKit SourceRules
CATALOGS = App/Resources/en.lproj/Localizable.strings $(filter-out App/Resources/en.lproj/%,$(wildcard App/Resources/*.lproj/Localizable.strings))
XCODEBUILD = xcodebuild -project Tennis.xcodeproj -scheme Tennis -derivedDataPath .build/xcode CODE_SIGNING_ALLOWED=NO

.PHONY: check unit coverage rules viewer project build test screenshots graphics

check: coverage rules viewer

unit:
	swift test --enable-code-coverage

coverage: unit
	swift run -q source-rules coverage $(CODECOV) $(MEASURED)

rules:
	swift run -q source-rules functions Sources App/Sources
	swift run -q source-rules types Sources Tests App/Sources UITests
	swift run -q source-rules strings $(CATALOGS)

$(VIEWER_CLONE):
	git clone --quiet $(VIEWER_REPO) $(VIEWER_CLONE)
	git -C $(VIEWER_CLONE) checkout --quiet $(VIEWER_REF)

viewer: $(if $(filter $(VIEWER_CLONE)/viewer,$(VIEWER_DIR)),$(VIEWER_CLONE))
	swift run -q share-fixtures > .build/share-fixtures.json
	SHARE_FIXTURES=$(CURDIR)/.build/share-fixtures.json VIEWER_DIR=$(abspath $(VIEWER_DIR)) node --test Tests/Viewer/

project:
	xcodegen generate

build: project
	$(XCODEBUILD) -destination 'platform=watchOS Simulator,name=$(WATCH)' build

test: project
	$(XCODEBUILD) -destination 'platform=watchOS Simulator,name=$(WATCH)' test

screenshots: project
	scripts/screenshots.sh docs/images

graphics:
	swift scripts/store_graphics.swift icon
	swift scripts/store_graphics.swift hero
