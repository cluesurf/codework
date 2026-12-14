# Format R source into canonical tidyverse style:
#   air format main.r
#   Rscript -e 'styler::style_file("main.r")'
library(styler)

unformatted <- 'greet<-function(name){paste0("Hello, ",name,"!")}'
formatted <- style_text(unformatted)

cat(formatted, sep = "\n")
