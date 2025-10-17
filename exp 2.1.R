install.packages("tm")
install.packages("wordcloud")

library(tm)
library(wordcloud)

data("crude")

corpus <- Corpus(VectorSource(crude))

corpus_clean <- tm_map(corpus, content_transformer(tolower))
corpus_clean <- tm_map(corpus_clean, removePunctuation)
corpus_clean <- tm_map(corpus_clean, removeNumbers)
corpus_clean <- tm_map(corpus_clean, removeWords, stopwords("en"))
corpus_clean <- tm_map(corpus_clean, stripWhitespace)

tdm <- TermDocumentMatrix(corpus_clean)
m <- as.matrix(tdm)
word_freqs <- sort(rowSums(m), decreasing = TRUE)
df <- data.frame(word = names(word_freqs), freq = word_freqs)

wordcloud(words = df$word, freq = df$freq, min.freq = 2, random.order = FALSE)