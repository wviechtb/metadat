\name{dat.valstad2017}
\docType{data}
\alias{dat.valstad2017}
\title{Studies on the Correlation Between Central and Peripheral Oxytocin Concentrations}
\description{Results from 17 studies on the correlation between central and peripheral oxytocin concentrations.}
\usage{
dat.valstad2017
}
\format{
The data frame contains the following columns:
\tabular{lll}{
\bold{study}     \tab \code{integer}   \tab study number \cr
\bold{es.id}     \tab \code{integer}   \tab effect size number \cr
\bold{study.id}  \tab \code{character} \tab study authors and year (with a letter if a study contributed multiple estimates) \cr
\bold{year}      \tab \code{integer}   \tab publication year \cr
\bold{yi}        \tab \code{numeric}   \tab r-to-z transformed correlation coefficient \cr
\bold{vi}        \tab \code{numeric}   \tab corresponding sampling variance \cr
\bold{condition} \tab \code{character} \tab experimental condition (b = baseline, n = after intranasal administration of oxytocin, p = after peripheral administration of oxytocin, s = after experimentally induced stress, o = other) \cr
\bold{csl}       \tab \code{character} \tab central sampling location (csf = cerebrospinal fluid, cea = central amygdala, hc = hippocampus, hyp = hypothalamus) \cr
\bold{species}   \tab \code{character} \tab species (h = humans, r = rats or mice, nhp = non-human primates, s = sheep) \cr
\bold{bam}       \tab \code{character} \tab biochemical analysis method (ria = radioimmunoassay, eia = enzyme immunoassay, o = liquid chromatography-mass spectrometry) \cr
\bold{ext}       \tab \code{character} \tab whether peptides were extracted from the samples before the analysis (y = yes, n = no, o = analyzed with liquid chromatography-mass spectrometry) \cr
\bold{rep}       \tab \code{character} \tab source of the correlation (rep = reported in the article, scrape = read off a scatterplot, tab = computed from a table of individual values, unrep = not reported in the article and requested from its authors) \cr
\bold{dichrep}   \tab \code{character} \tab \code{rep} dichotomized (rep = reported in the article, unrep = all others)
}
}
\details{
   Oxytocin concentrations in blood are often used as an index of the concentrations in the central nervous system. Valstad et al. (2017) examined to what extent the two are related, based on studies in humans and animals in which oxytocin was sampled both centrally and peripherally.

   The effect size measure is the r-to-z transformed correlation coefficient. Correlations based on repeated measurements of the same subjects under similar conditions were pooled into a single estimate, while those obtained under dissimilar conditions were kept as separate estimates. The sampling variances of estimates based on repeated measurements were adjusted accordingly (assuming a correlation of 0.5 when the dependence was unknown), so \code{vi} is not always equal to \eqn{1/(n-3)}. The models in the paper do not include a random effect for studies, although some of them contributed multiple estimates (see variable \code{study}).

   The estimate from Striepens et al. (2013) is coded as \code{condition = "n"}, but is based on a mix of subjects from the intranasal oxytocin (n = 11) and baseline (n = 4) conditions.
}
\source{
   Valstad, M., Alvares, G. A., Egknud, M., Matziorinis, A. M., Andreassen, O. A., Westlye, L. T., & Quintana, D. S. (2017). The correlation between central and peripheral oxytocin concentrations: A systematic review and meta-analysis. \emph{Neuroscience & Biobehavioral Reviews}, \bold{78}, 117--124. \verb{https://doi.org/10.1016/j.neubiorev.2017.04.017}

   Data and analysis script: \verb{https://osf.io/aj55y/}
}
\author{
   Spilios Dimakopoulos, \url{https://github.com/SpiliosDimakopoulos}
}
\examples{
### copy data into 'dat' and examine data
dat <- dat.valstad2017
dat[c(1,3,5:9)]

\dontrun{
### load metafor package
library(metafor)

### meta-analysis of the transformed correlations using a random-effects model
res <- rma(yi, vi, data=dat, slab=study.id)
res

### average correlation with 95\% CI
predict(res, digits=2, transf=transf.ztor)

### forest plot
forest(res, atransf=transf.ztor, at=transf.rtoz(c(-0.9, -0.5, 0, 0.5, 0.9)),
       cex=0.8, header="Author(s) and Year")

### analysis without the study by Wang et al. (2013)
sav <- rma(yi, vi, data=dat, subset=study.id != "Wang et al., 2013")
predict(sav, digits=2, transf=transf.ztor)

### average correlation within each experimental condition (the results differ somewhat
### from those in the paper, where the MAc package was used for the subgroup analyses)
lapply(split(dat, dat$condition), function(x)
   predict(rma(yi, vi, data=x), digits=2, transf=transf.ztor))
}
}
\keyword{datasets}
\concept{medicine}
\concept{psychiatry}
\concept{correlation coefficients}
\concept{subgroup analysis}
\section{Concepts}{
   medicine, psychiatry, correlation coefficients, subgroup analysis
}
