pkgs <- c("tidyverse", "gapminder") # vector of desired package names 

for (pkg in pkgs) { # loop over package names 
  # if a given pkg doesn't exist locally, install it from CRAN 
  if (!requireNamespace(pkg, quietly = TRUE)) { 
    install.packages(pkg)
  }
  library(pkg, character.only = TRUE) # load pkg 
}