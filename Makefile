CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4850-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4850 demo
grafico:
	./bin/ara4850 grafico assets/grafico.svg
serve:
	./bin/ara4850 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4850 demo
	./bin/ara4850 grafico /tmp/ara4850-grafico.svg
	diff assets/grafico.svg /tmp/ara4850-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4850-bin
clean:
	rm -f bin/ara4850-bin
