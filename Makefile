SRCS = brackets.Rmd text.Rmd
OBJS = ${SRCS:.Rmd=.md}

all : $(OBJS)

%.md : %.Rmd
	Rscript -e "library(knitr); knit(\"$<\")"
