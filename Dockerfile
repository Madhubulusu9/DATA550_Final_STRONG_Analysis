
FROM rocker/tidyverse:4.6.1 AS base

RUN mkdir -p /home/rstudio/project
WORKDIR /home/rstudio/project

RUN mkdir -p renv

COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN mkdir -p renv/.cache
ENV RENV_PATHS_CACHE=renv/.cache

RUN Rscript -e "renv::restore(prompt = FALSE)"

###### DO NOT EDIT STAGE 1 BUILD LINES ABOVE ######

FROM rocker/tidyverse:4.6.1

RUN mkdir -p /home/rstudio/project
WORKDIR /home/rstudio/project

COPY --from=base /home/rstudio/project .

ENV RENV_PATHS_CACHE=renv/.cache

RUN apt-get update && apt-get install -y \
texlive-latex-base \
texlive-latex-extra \
texlive-fonts-recommended \
texlive-xetex \
&& rm -rf /var/lib/apt/lists/*
  
COPY Makefile Makefile
COPY strong_analysis.Rmd strong_analysis.Rmd

RUN mkdir -p code data output report

COPY data/strong_simulated.rds data/strong_simulated.rds
COPY code/ code/
  
  ENTRYPOINT ["sh", "-c", "make all && cp strong_analysis.html strong_analysis.pdf report/"]
