CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3517-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3517 demo
grafico:
	./bin/ara3517 grafico assets/grafico.svg
serve:
	./bin/ara3517 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3517 demo
	./bin/ara3517 grafico /tmp/ara3517-grafico.svg
	diff assets/grafico.svg /tmp/ara3517-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3517-bin
clean:
	rm -f bin/ara3517-bin
