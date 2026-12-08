LATEXMK ?= latexmk
MAIN ?= main
DIST_DIR ?= dist
DIST_PDF ?= $(DIST_DIR)/UK_AI_Robotics_IP_Report.pdf

.PHONY: all pdf clean distclean

all: pdf

pdf:
	$(LATEXMK) -pdf $(MAIN).tex
	mkdir -p $(DIST_DIR)
	cp $(MAIN).pdf $(DIST_PDF)

clean:
	$(LATEXMK) -c $(MAIN).tex
	rm -f *.acn *.acr *.alg *.glg *.glo *.gls *.ist *.run.xml *.bcf

distclean: clean
	$(LATEXMK) -C $(MAIN).tex
	rm -f $(MAIN).pdf
