#  data from:
#
#    D. K. McClish.
#    Combining and comparing area estimates across studies or strata.
#    Medical Decision Making, 12(4):274-279, 1992.
#    https://doi.org/10.1177/0272989X9201200405
#
#    Table 2
#
#
#  originally from Ref. [11]:
#
#    D. Mossman, E. Somoza.
#    Maximizing diagnostic information
#    from the dexamethasone suppression test.
#    Archives of General Psychiatry, 46(7):46:653-660, 1989.
#    https://doi.org/10.1001/archpsyc.1989.01810070079013

dat.mcclish1992 <- cbind.data.frame("study"   = c("Aggernaes", "Carroll", "Coppen",
                                                  "Mendlewicz", "Peselow", "Schatzberg",
                                                  "Stokes"),
                                    "year"    = as.integer(c(1983, 1981, 1982, 1982,
                                                             1982, 1983, 1984)),
                                    "n"       = as.integer(c(67, 367, 198, 95, 101, 96, 188)),
                                    "cases"   = as.integer(c(34,215,119,54,52,65,111)),
                                    "controls"= as.integer(c(33,152,79,41,49,31,77)),
                                    "assay"   = factor(c("CPB","RIA")[c(2,1,2,2,1,2,2)]),
                                    "auc"     = c(0.789, 0.724, 0.851, 0.876,
                                                  0.782, 0.702, 0.652),
                                    "se"      = c(0.057, 0.025, 0.028, 0.029,
                                                  0.102, 0.056, 0.038))

# include year in study labels
dat.mcclish1992$study <- paste0(dat.mcclish1992$study, " et al. (", dat.mcclish1992$year, ")")

# sort rows by publication year
#dat.mcclish1992 <- dat.mcclish1992[order(dat.mcclish1992$year),]
#row.names(dat.mcclish1992) <- NULL

save("dat.mcclish1992", file="data/dat.mcclish1992.rda")
