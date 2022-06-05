FILES = \
	Presentation-2022_05_20\:-What-Is-Next-For-Superfluid-Protocol.org \
    Presentation\:-Composability-Extremists.org \

build: $(FILES)

clean:
	rm -f $(FILES)

.PHONY: build clean

Presentation-2022_05_20\:-What-Is-Next-For-Superfluid-Protocol.org : Presentation-2022reactor-whatsnext/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation\:-Composability-Extremists.org : Presentation-compoextreme/index.org
	./utils/normalize-org-file.sh "$<" "$@"