install.packages("tm")
library(tm)

data("crude")

#Unique words
docs1 <- Corpus(VectorSource(c("oil price demand", "petrol diesel refinery","energy gas reserves")))
tdm1 <- TermDocumentMatrix(docs1, control = list(weighting = weightTfIdf))
as.matrix(tdm1)

#Similar documents
docs2 <- Corpus(VectorSource(c("oil price demand", "oil price demand", "oil price demand")))
tdm2 <- TermDocumentMatrix(docs2, control = list(weighting = weightTfIdf))
as.matrix(tdm2)

#Repeated word
docs3 <- Corpus(VectorSource(c("oil oil oil price", "oil oil refinery", "oil price petrol")))
tdm3 <- TermDocumentMatrix(docs3, control = list(weighting = weightTfIdf))
as.matrix(tdm3)