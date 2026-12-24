# Valstad, M., Alvares, G. A., Egknud, M., Matziorinis, A. M., Andreassen, O.
# A., Westlye, L. T., & Quintana, D. S. (2017). The correlation between central
# and peripheral oxytocin concentrations: A systematic review and meta-analysis.
# Neuroscience & Biobehavioral Reviews, 78, 117-124.
# https://doi.org/10.1016/j.neubiorev.2017.04.017

# the csv file is the data frame created by the analysis script at https://osf.io/aj55y/

dat.valstad2017 <- read.csv("data-raw/dat.valstad2017.csv", header=TRUE, stringsAsFactors=FALSE)

dat.valstad2017$X <- NULL

# add missing space in some of the labels ('et al.,2013d')
dat.valstad2017$study.id <- sub(".,2", "., 2", dat.valstad2017$study.id, fixed=TRUE)

# study number (letters after the year distinguish multiple estimates from the same study)
study <- sub("[a-f]$", "", dat.valstad2017$study.id)
dat.valstad2017 <- cbind(study=match(study, unique(study)), dat.valstad2017)

save(dat.valstad2017, file="data/dat.valstad2017.rda")
