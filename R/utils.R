

# According to 
# https://www.kingarthurbaking.com/pro/formulas
# Baker's percentage of water is
# added-water : flour
# water in flour is *not* included!!!


if (FALSE) {
  character(0) |> 
    cat(sep = '\n') # an empty line
  character(0) |> 
    sprintf(fmt = '%s\n') |>
    cat(sep = '') # no empty line. preferred!!
}




add_author_url1 <- \(x) {
  n_aut <- length(x$author)
  if (!n_aut) return(x)
  if (n_aut != 1L) stop('@author must be len-1')
  if (ansi_has_any(x$author, link = TRUE)) return(x)
  if (!length(x$url)) return(x)
  x$author <- x$url[1L] |>
    style_hyperlink(url = _, text = x$author)
  x$url <- x$url[-1L]
  return(x)
}








