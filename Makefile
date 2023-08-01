FILES = \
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

build: $(FILES)

clean:
	rm -f $(FILES)

.PHONY: build clean

%.org: %/index.org
	./utils/normalize-org-file.sh "$<" "$@"
