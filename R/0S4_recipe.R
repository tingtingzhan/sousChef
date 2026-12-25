# '\u2318' 
# c('\u058d', '\u058e')

#' @title \linkS4class{recipe}
#' 
#' @slot misc,water slots of \link[sousChef.ingredient]{ingredient-class}
#' 
#' @slot call \link[base]{name}, the function name to create this \linkS4class{recipe}
#' 
#' @slot flavor \link[base]{character} scalar with Unicode symbols
#' 
#' @slot author \link[base]{character} scalar
#' @slot tool \link[base]{list} of kitchen \link[sousChef.tool]{tool-class}es
#' 
#' @slot date \link[base]{Date} scalar
#' 
#' @slot url \link[base]{character} scalar or \link[base]{vector}, URL of original recipe
#' @slot youtube \link[base]{character} scalar or \link[base]{vector}, YouTube ID of original recipe
# @slot doi \link[base]{character} scalar or \link[base]{vector}
#' 
#' @slot pros,cons \link[base]{character} scalars or \link[base]{vector}s, pros and cons
#' 
#' @slot portion \link[base]{numeric} scalar or \link[base]{vector}, weight of raw portion (in grams)
#' 
#' @importClassesFrom sousChef.ingredient ingredient
#' @export
setClass(Class = 'recipe', contains = 'ingredient', slots = c(
  
  call = 'name',
  flavor = 'character',
  
  author = 'character',
  youtube = 'character',
  url = 'character',
  
  #doi = 'character',
  pros = 'character', cons = 'character',
  portion = 'numeric',
  tool = 'list',
  date = 'Date'
  
), prototype = prototype(
  # key = 'null', # backward compatibility (no longer needed!!)
  date = as.Date.numeric(numeric()) # must!!
))



#' @rdname recipe-class
#' 
#' @param no_eval ..
#' 
#' @param ... raw user input
#' 
#' @details
#' The helper function [recipe()] converts raw user input into the (slots of) \linkS4class{recipe}-class.
#' 
#' @importFrom sousChef.ingredient .clean_ingredient
#' @importFrom sousChef.utils sys_call_name
#' @importFrom fastmd all_objects_search
#' @export
recipe <- \(no_eval = sys_call_name(which = -2), ...) {
  
  no_eval
  
  x <- list(...)
  if (!length(x$call)) x$call <- call(name = 'quote', no_eval)
  
  #obj <- list(
  #  asNamespace('sousChef'),
  #  #asNamespace('sousChef.recipe'),
  #  .GlobalEnv
  #) |>
  #  lapply(FUN = as.list.environment) |>
  #  do.call(what = 'c', args = _)
  
  #is_author <- obj |>
  #  vapply(FUN = inherits, what = 'author', FUN.VALUE = NA)
  #is_youtube <- obj |>
  #  vapply(FUN = inherits, what = 'youtube', FUN.VALUE = NA)
  #is_youtubeRecipe <- obj |>
  #  vapply(FUN = inherits, what = 'youtubeRecipe', FUN.VALUE = NA)
  
  x <- x |>
    .clean_ingredient() |>
    add_author_url1() |>
    #Reduce(f = '+', init = _, x = obj[is_youtube]) |>
    #Reduce(f = '+', init = _, x = obj[is_youtubeRecipe]) |>
    #Reduce(f = '+', init = _, x = obj[is_author])
    Reduce(
      f = '+', init = _, 
      x = all_objects_search(
        what = c('author', 'youtube', 'youtubeRecipe')
      )
    )
  
  # non-standard author
  
  if (length(x$juniorscheesecakecookbook)) {
    if (length(x$juniorscheesecakecookbook) > 1L) stop('only allow len-1 `juniorscheesecakecookbook`')
    x$author <- x$juniorscheesecakecookbook |>
      sprintf(fmt = 'Junior\'s Cheesecake Cookbook p.%d') |>
      style_hyperlink(url = 'https://www.juniorscheesecake.com/products/juniors-cheesecake-cookbook', text = _)
    x$juniorscheesecakecookbook <- NULL
  }
  
  c(list(Class = 'recipe'), x) |> 
    do.call(what = 'new', args = _)
  
}



