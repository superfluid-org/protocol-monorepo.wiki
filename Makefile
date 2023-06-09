FILES = \
	Presentation-2022_05_20-What-Is-Next-For-Superfluid-Protocol.org \
	Presentation-Composability-Extremists.org \
	Presentation-How-To-Test-Your-Super-App.org \
	Presentation-flow-distributions.org \
	Presentation-functional-solidity.org \
	Presentation-make-frictionless-money.org \
	Presentation-functional-solidity-v2.org \

build: $(FILES)

clean:
	rm -f $(FILES)

.PHONY: build clean

Presentation-functional-solidity-v2.org: Presentation-functional-solidity-v2/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation-make-frictionless-money.org: Presentation-make-frictionless-money/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation-functional-solidity.org: Presentation-functional-solidity/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation-flow-distributions.org: Presentation-flow-distributions/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation-2022_05_20-What-Is-Next-For-Superfluid-Protocol.org : Presentation-2022reactor-whatsnext/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation-Composability-Extremists.org : Presentation-compoextreme/index.org
	./utils/normalize-org-file.sh "$<" "$@"
Presentation-How-To-Test-Your-Super-App.org : Presentation-howtotestsuperapp/index.org
	./utils/normalize-org-file.sh "$<" "$@"
