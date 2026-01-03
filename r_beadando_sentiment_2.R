#Sentiment analysis of car brands on twitter feeds.

#Import packages and set working directory
install.packages("SnowballC")
install.packages("tm")
install.packages("twitteR")
install.packages("syuzhet")
install.packages("devtools")
install.packages("twitteR")
install.packages("plyr")
install.packages("RCurl")
install.packages("base64enc")
install.packages("rtweet")
install.packages("tidyverse")
install.packages("httpuv")
install.packages("openxlsx")

library("SnowballC")
library("tm")
library("twitteR")
library("syuzhet")
library("devtools")
library("twitteR")
library("plyr")
library("RCurl")
library("base64enc")
library("rtweet")
library("tidyverse")
library("httpuv")
library("openxlsx")

setwd("~/2_bgf/corvinus/tobbvaltozos_adadtelemezes/R/beadando")


#Twitter autentification - using API
consumer_key <- 'xxxxxxxxxxxxxxxxxx'
consumer_secret <- 'xxxxxxxxxxxxxxxxxxx'
access_token <- 'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx'
access_secret <- 'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx'

token <- create_token(
  app = "corvinus_1",
  consumer_key = api_key,
  consumer_secret = api_secret)
get_token()
setup_twitter_oauth(consumer_key, consumer_secret, access_token, access_secret)

#Download tweets

tweets_toyota <- userTimeline("Toyota", n=1500)
n.tweet_toyota <- length(tweets_toyota)
n.tweet_toyota
tweets_toyota.df <- twListToDF(tweets_toyota) 

tweets_nissan <- userTimeline("Nissan", n=1500)
n.tweet <- length(tweets)
n.tweet
tweets_nissan.df <- twListToDF(tweets_nissan) 

tweets_ford <- userTimeline("Ford", n=1500)
n.tweet_ford <- length(tweets_ford)
n.tweet_ford
tweets_ford.df <- twListToDF(tweets_ford) 

tweets_vw <- userTimeline("Volkswagen", n=1500)
n.tweet_vw <- length(tweets_vw)
n.tweet_vw
tweets_vw.df <- twListToDF(tweets_vw) 

tweets_bmw <- userTimeline("BMW", n=1500)
n.tweet <- length(tweets)
n.tweet
tweets_bmw.df <- twListToDF(tweets_bmw) 


#Deleting unnecessary characters
tweets_toyota.df2 <- gsub("http.*","",tweets_toyota.df$text) 
tweets_toyota.df2 <- gsub("https.*","",tweets_toyota.df2)
tweets_toyota.df2 <- gsub("#.*","",tweets_toyota.df2)
tweets_toyota.df2 <- gsub("@","",tweets_toyota.df2)
head(tweets_toyota.df2)

tweets_vw.df2 <- gsub("http.*","",tweets_vw.df$text) 
tweets_vw.df2 <- gsub("https.*","",tweets_vw.df2)
tweets_vw.df2 <- gsub("#.*","",tweets_vw.df2)
tweets_vw.df2 <- gsub("@","",tweets_vw.df2)
head(tweets_vw.df2)

tweets_ford.df2 <- gsub("http.*","",tweets_ford.df$text) 
tweets_ford.df2 <- gsub("https.*","",tweets_ford.df2)
tweets_ford.df2 <- gsub("#.*","",tweets_ford.df2)
tweets_ford.df2 <- gsub("@","",tweets_ford.df2)
head(tweets_ford.df2)


#Evaulation the tweets: positiv, negativ, neutral; Toyota, VW and Ford brands

word_toyota.df <- as.vector(tweets_toyota.df2)  
emotion_toyota.df <- get_nrc_sentiment(word_toyota.df) 
head(emotion_toyota.df)
str(emotion_toyota.df)
sum(emotion_toyota.df$negative)
sum(emotion_toyota.df$positive)

sent.value_toyota <- get_sentiment(word_toyota.df)
category_senti_toyota <- ifelse(sent.value_toyota < 0, "Negative", ifelse(sent.value_toyota > 0, "Positive", "Neutral"))
table(category_senti_toyota)
adatok_toyota <- as.data.frame(table(category_senti_toyota))
adatok_toyota


sent.value_vw <- get_sentiment(tweets_vw.df2)
category_senti_vw <- ifelse(sent.value_vw < 0, "Negative", ifelse(sent.value_vw > 0, "Positive", "Neutral"))
table(category_senti_vw)
adatok_vw <- as.data.frame(table(category_senti_vw))
adatok_vw

sent.value_ford <- get_sentiment(tweets_ford.df2)
category_senti_ford <- ifelse(sent.value_ford < 0, "Negative", ifelse(sent.value_ford > 0, "Positive", "Neutral"))
table(category_senti_ford)
adatok_ford <- as.data.frame(table(category_senti_ford))
adatok_ford


#Write an excell with all outputs 
wb_toyota<-createWorkbook()
addWorksheet(wb_toyota, "Toyota")
writeData(wb_toyota, "Toyota", adatok_toyota)
saveWorkbook(wb_toyota, "Toyota.xlsx", overwrite = TRUE)

addWorksheet(wb_toyota, "Volkswagen")
writeData(wb_toyota, "Volkswagen", adatok_vw)
saveWorkbook(wb_toyota, "Toyota.xlsx", overwrite = TRUE)

addWorksheet(wb_toyota, "Ford")
writeData(wb_toyota, "Ford", adatok_ford)
saveWorkbook(wb_toyota, "Toyota.xlsx", overwrite = TRUE)
