dt <- as.Date('2020-04-30', '%Y-%m-%d')

url <- format(dt, "ftp://ftp.cetip.com.br/MediaCDI/%Y%m%d.txt")

txt <- readLines(url, skipNul = TRUE)

cdi <- as.numeric(gsub(" ", "", txt))/100

library(bizdays)

cal <- create.calendar("ANBIMA", holidays = holidaysANBIMA, weekdays = c("saturday", "sunday"))

datas <- bizseq(from = as.Date("2018-07-01"), to = as.Date("2018-07-19"), cal = cal)

read_cdi <- function(dt) {
  stopifnot(is(dt, "Date"), length(dt) == 1)
  url <- format(dt, "ftp://ftp.cetip.com.br/MediaCDI/%Y%m%d.txt")
  txt <- readLines(url, skipNul = TRUE)
  cdi <- as.numeric(gsub(" ", "", txt))/100
  return(cdi)
}


res <- map_dbl(datas, read_cdi)