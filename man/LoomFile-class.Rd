\name{LoomFile}
\alias{LoomFile}
\alias{LoomFile-class}

\docType{class}

\title{LoomFile objects}

\description{
    A \code{LoomFile} class represents a loom file based on the Linnarsson Lab's
    \href{https://linnarssonlab.org/loompy/index.html}{Loom File Format}.  A loom
    file is encoded as an hdf5 file. A loom file consists of a main matrix,
    optional additional layers, a variable number of row and column annotations
    and sparse graph objects.  It is used to efficiently store very large omics
    datasets.

    The \code{LoomFile} class extends the functionality of the
    \code{\link[BiocIO:BiocFile-class]{BiocFile}} from the \code{BiocIO}
    package.
}

\usage{
LoomFile(path)
}

\arguments{
    \item{path}{\code{character(1)} The path to a loom file.}
}

\value{
    A \code{LoomFile} object.
}

\examples{
l1_file <- system.file(
    "extdata", "L1_DRG_20_example.loom", package = "LoomExperiment"
)
lf <- LoomFile(l1_file)
lf
path(lf)

## import the loom file as a SingleCellLoomExperiment
import(lf, type = "SingleCellLoomExperiment")
}

\seealso{
    \code{\link[BiocIO:BiocFile-class]{BiocFile}},
    \code{\link[=import,LoomFile,ANY,ANY-method]{import}},
    \code{\link[=export,LoomExperiment,LoomFile,ANY-method]{export}}
}

\author{
Daniel Van Twisk
}
