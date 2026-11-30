all: krzysztof.rzymkowski.pdf Makefile

view: all
	xreader *.pdf	

%.html: %.md
	echo '<meta charset="UTF-8" /><style>@page {margin:1cm} body{font-size: 14px} h1,h2,h3,h4,h5,h6,ul{margin-bottom:10px;margin-top:10px}</style>' > $@
	pandoc $< >> $@
%.pdf: %.html
	weasyprint $< $@
setup:
	sudo apt-get install weasyprint pandoc
clean:
	rm -f *.html *.pdf
