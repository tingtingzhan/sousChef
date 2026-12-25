

#' @title \link[methods]{Arith} Methods
#' 
#' @description
#' \link[methods]{Arith} methods involving \linkS4class{author}, \linkS4class{youtube} and \linkS4class{youtubeRecipe} classes.
#' 
#' @param e1,e2 see **Usage**
#' 
#' @name Arith_author
#' @aliases +,list,author-method
#' @export
setMethod(f = '+', signature = signature(e1 = 'list', e2 = 'author'), definition = \(e1, e2) {
  e1 |>
    within.list(expr = {
      author_new <- e2 |>
        format.author() # will find `author`!!
      if (length(author_new)) {
        author <- author_new
        rm(list = e2@name) 
      } # else do nothing
      rm(author_new)
    })
})
# For the use of \link[base]{Reduce}, we do **not** need to define `+.author.list`.



#' @rdname Arith_author
#' @aliases +,list,youtube-method
#' @export
setMethod(f = '+', signature = signature(e1 = 'list', e2 = 'youtube'), definition = \(e1, e2) {
  e1 |>
    within.list(expr = {
      if (!exists('author', inherits = FALSE) || !length(author)) {
        author <- e2 |>
          format.youtube()
        if (length(author)) rm(list = e2@name) else rm(author)
      } # else do nothing
    })
})
# For the use of \link[base]{Reduce}, we do **not** need to define `+.youtube.list`.


#' @rdname Arith_author
#' @aliases +,list,youtubeRecipe-method
#' @export
setMethod(f = '+', signature = signature(e1 = 'list', e2 = 'youtubeRecipe'), definition = \(e1, e2) {
  e1 |>
    within.list(expr = {
      if (!exists('author', inherits = FALSE) || !length(author)) {
        author <- e2 |>
          format.youtubeRecipe()
        if (length(author)) rm(list = e2@name) else rm(author)
      } # else do nothing
    })
})
# For the use of \link[base]{Reduce}, we do **not** need to define `+.youtubeRecipe.list`.



