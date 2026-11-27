## Start with the tidyverse docker image, pinned to the R version used for the paper (R 4.1.1).
## This image is amd64-only; the platform flag lets it run (emulated) on Apple Silicon too.
## Its CRAN repo is frozen to a 2021-10-29 snapshot, so packages installed below match that era.
FROM --platform=linux/amd64 rocker/tidyverse:4.1.1

WORKDIR /home/rstudio

### Get R package libraries
## libglu1-mesa, libtcl8.6, libtk8.6: needed by rgl and tcltk (pulled in via TSclust)
## libxt6: needed by R's X11 graphics module
RUN apt-get update && apt-get install -y \
     libnetcdf-dev \
     libglu1-mesa \
     libtcl8.6 \
     libtk8.6 \
     libxt6 \
     && apt-get clean

## Headless container: stop rgl from trying to open an X11 display
ENV RGL_USE_NULL=TRUE

## The RStudio Server bundled with this image (2021.09) never finishes starting its R session
## under Rosetta emulation on Apple Silicon. Upgrade the IDE only; R itself stays at 4.1.1.
ENV RSTUDIO_VERSION=2024.12.1+563
RUN wget -q https://download2.rstudio.org/server/focal/amd64/rstudio-server-2024.12.1-563-amd64.deb -O /tmp/rstudio.deb \
     && dpkg -i /tmp/rstudio.deb \
     && rm /tmp/rstudio.deb

RUN install2.r --error \
    here \
    TSclust \
    dtwclust \
    fossil \
    caret \
    combinat \
    reshape \
    reshape2 \
    zoo \
    rworldmap \
    pheatmap \
    officer \
    flextable \
    mclust \
    fpc \
    factoextra \
    FactoMineR \
    e1071 \
    dbscan \
    corrplot \
    Rtsne \
    RANN

ADD . /home/rstudio/main_project

RUN chmod -R a+rwX /home/rstudio/main_project

WORKDIR /home/rstudio/main_project

## RUN Rscript -e 'devtools::install_dev_deps()'
