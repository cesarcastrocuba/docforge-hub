.PHONY: check site clean

check:
	docforge hub check .

site: check
	docforge hub build .
	quarto render

clean:
	rm -rf site _site .quarto _quarto.yml
