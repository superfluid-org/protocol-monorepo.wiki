FILES = \
    Presentation\:-Composability-Extremists.org

build: $(FILES)

clean:
	rm -f $(FILES)

.PHONY: build clean

Presentation\:-Composability-Extremists.org : Presentation-compoextreme/index.org
	./utils/normalize-org-file.sh "$<" "$@"
