\name{dat.mcclish1992}
\docType{data}
\alias{dat.mcclish1992}
\title{Studies on the Dexamethasone Suppression Test.}
\description{Results from seven studies reporting the area under the curve (AUC) of the dexamethasone suppression test.}
\usage{
dat.mcclish1992
}
\format{
The data frame contains the following columns:
\tabular{lll}{
\bold{study}    \tab \code{character} \tab study identifier \cr
\bold{year}     \tab \code{integer}   \tab study year \cr
\bold{n}        \tab \code{integer}   \tab total number of subjects \cr
\bold{cases}    \tab \code{integer}   \tab number of cases \cr
\bold{controls} \tab \code{integer}   \tab number of controls \cr
\bold{assay}    \tab \code{factor}    \tab type of assay (\dQuote{CPB} or \dQuote{RIA}) \cr
\bold{auc}      \tab \code{numeric}   \tab area under the curve (AUC) estimate \cr
\bold{se}       \tab \code{numeric}   \tab standard error\cr
}
}
\details{
   McClish (1992) considered problems of comparing and combining studies investigating diagnostic tests based on their reported \emph{area under the curve (AUC)} values. As a data example, a set of seven studies reported by Mossman and Somoza (1998) was considered, in which the accuracy of the \emph{dexamethasone suppression test (DST)} had been investigated. The DST is used to assess pituitary-adrenal dysregulation, which is linked to several psychiatric disorders. The seven studies had employed two types of assays for the DST, namely, \emph{competitive protein binding (CPB)} and \emph{radioimmunoassay (RIA)}.
}
\source{
   McClish, D. K. (1992). Combining and comparing area estimates across studies or strata. \emph{Medical Decision Making}, \bold{12}(4):274--279. \verb{https://doi.org/10.1177/0272989X9201200405}
}
\references{
   D. Mossman, E. Somoza. (1989). Maximizing diagnostic information from the dexamethasone suppression test. \emph{Archives of General Psychiatry}, \bold{46}(7):46:653--660. \verb{https://doi.org/10.1001/archpsyc.1989.01810070079013}
}
\author{
   Christian Roever, \email{christian.roever@med.uni-goettingen.de}
}
\examples{
# show plain data
dat.mcclish1992

\dontrun{
# compute effect sizes
library(metafor)
es <- escalc(measure="AUC",
             yi=auc, sei=se, ni=n,
             slab=study, data=dat.mcclish1992)

# perform (overall) meta analysis
rma(es)

# perform meta regression (by assay subgroup)
rma(es, mods=~assay-1)

# perform Bayesian meta-analysis
# (uniform effect and heterogeneity priors)
library(bayesmeta)
bma <- bayesmeta(es)

# illustrate results
forestplot(bma, zero=0.5, xlab="AUC")

# perform Bayesian meta-regression (by assay subgroups)
assaytype <- model.matrix(~assay-1, data=dat.mcclish1992)
colnames(assaytype) <- c("CPB", "RIA")
bmreg <- bmr(es, X=assaytype)
forestplot(bmreg, zero=0.5, xlab="AUC")
}
}
\keyword{datasets}
\concept{medicine}
\concept{psychiatry}
\concept{psychology}
\concept{diagnostic accuracy studies}
\concept{proportions}
\concept{common language effect sizes}
\section{Concepts}{
   medicine, psychology, psychiatry, diagnostic accuracy studies, proportions, common language effect sizes
}
