ORG_FILES = \
	Presentation-20220922-community-call.org \
	Presentation-introduce-hot-fuzz.org \
	Presentation-2022reactor-whatsnext.org \
	Presentation-denotational-payment.org \
	Presentation-compoextreme.org \
	Presentation-how-to-test-super-app.org \
	Presentation-flow-distributions.org \
	Presentation-functional-solidity.org \
	Presentation-make-frictionless-money.org \
	Presentation-functional-solidity-v2.org \
	Presentation-compare-continuous-time-swaps.org \

build: build-org-files

build-org-files: $(ORG_FILES)

clean:
	rm -f $(ORG_FILES)

.PHONY: build build-* clean

%.org: %/index.org ./utils/normalize-org-file.sh
	./utils/normalize-org-file.sh "$<" "$@"
