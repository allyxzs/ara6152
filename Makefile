CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6152
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6152 demo
grafico:
	./bin/ara6152 grafico assets/grafico.svg
serve:
	./bin/ara6152 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6152 demo
	./bin/ara6152 grafico /tmp/ara6152-grafico.svg
	diff assets/grafico.svg /tmp/ara6152-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6152-bin
clean:
	rm -f bin/ara6152
