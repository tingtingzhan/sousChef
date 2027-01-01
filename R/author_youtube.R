

#' @title \linkS4class{author}
#' 
#' @slot name \link[base]{character} scalar
#' 
#' @slot fmt \link[base]{character} scalar
#' 
#' @slot text \link[base]{character} scalar
#' 
#' @export 
setClass(Class = 'author', slots = c(
  name = 'character',
  fmt = 'character',
  text = 'character'
))

#' @rdname author-class
#' @param ... see **Slots**
#' @details
#' The helper function [author()] converts raw user input into the (slots of) a \linkS4class{author} object.
#' @export
author <- \(...) {
  new(Class = 'author', ...)
}


#' @importFrom sousChef.utils fmtURL
#' @export
format.author <- \(x, envir = parent.frame(), ...) {
  
  if (!exists(x@name, envir = envir, inherits = FALSE)) {
    return(invisible()) # do nothing!
  }
  
  if (length(x@text)) {
    txt <- x@text
  } else {
    if (!exists('author', envir = envir, inherits = FALSE)) {
      stop('user must provide `author`!')
    }
    txt <- get('author', envir = envir, inherits = FALSE)
    if (ansi_has_any(txt)) {
      stop('user must provide plain-character `author`!') 
    }
  }
  
  x@name |>
    get(envir = envir, inherits = FALSE) |>
    fmtURL(fmt = x@fmt, text = txt) |>
    assign(x = 'author', value = _, envir = envir)
  rm(list = x@name, envir = envir)
  return(invisible())

}



#' @rdname author-class
#' @param e1,e2 see **Usage**
#' @aliases +,list,author-method
#' @export
setMethod(f = '+', signature = signature(e1 = 'list', e2 = 'author'), definition = \(e1, e2) {
  e1 |>
    within.list(expr = {
      e2 |>
        format.author()
    })
})
# For the use of \link[base]{Reduce}, we do **not** need to define `+.author.list`.





#' @title \linkS4class{youtube}
#' 
#' @slot name \link[base]{character} scalar
#' 
#' @slot text \link[base]{character} scalar
#' 
#' @export 
setClass(Class = 'youtube', slots = c(
  name = 'character',
  text = 'character'
))

#' @rdname youtube-class
#' @param ... see **Slots**
#' @details
#' The helper function [youtube()] converts raw user input into the (slots of) a \linkS4class{youtube} object.
#' @export
youtube <- \(...) {
  new(Class = 'youtube', ...)
}


#' @importFrom sousChef.utils fmtURL
#' @export
format.youtube <- \(x, envir = parent.frame(), ...) {
  
  if (
    exists('author', envir = envir, inherits = FALSE) &&
    length(get('author', envir = envir, inherits = FALSE))
  ) {
    # target variable `author` already exists and has substantial value
    # do nothing!
    return(invisible())
  }
  
  if (!exists(x@name, envir = envir, inherits = FALSE)) {
    return(invisible()) # do nothing!
  }
  
  x@name |>
    get(envir = envir, inherits = FALSE) |>
    fmtURL(fmt = 'https://youtu.be/%s', text = x@text) |>
    assign(x = 'author', value = _, envir = envir)
  rm(list = x@name, envir = envir)
  return(invisible())
  
}


#' @rdname youtube-class
#' @param e1,e2 see **Usage**
#' @aliases +,list,youtube-method
#' @export
setMethod(f = '+', signature = signature(e1 = 'list', e2 = 'youtube'), definition = \(e1, e2) {
  e1 |>
    within.list(expr = {
      e2 |>
        format.youtube()
    })
})
# For the use of \link[base]{Reduce}, we do **not** need to define `+.youtube.list`.




#' @title \linkS4class{youtubeRecipe}
#' 
#' @slot name **named** \link[base]{character} scalar
#' 
#' @slot fmt \link[base]{character} scalar
#' 
#' @slot text1,text2 \link[base]{character} scalars
#' 
#' @export 
setClass(Class = 'youtubeRecipe', slots = c(
  name = 'character',
  fmt = 'character',
  text1 = 'character',
  text2 = 'character'
))


#' @rdname youtubeRecipe-class
#' @param ... see **Slots**
#' @details
#' The helper function [youtubeRecipe()] converts raw user input into the (slots of) a \linkS4class{youtubeRecipe} object.
#' @export
youtubeRecipe <- \(...) {
  new(Class = 'youtubeRecipe', ...)
}



#' @importFrom sousChef.utils fmtURL
#' @export
format.youtubeRecipe <- \(x, envir = parent.frame(), ...) {
  
  if (
    exists('author', envir = envir, inherits = FALSE) &&
    length(get('author', envir = envir, inherits = FALSE))
  ) {
    # target variable `author` already exists and has substantial value
    # do nothing!
    return(invisible())
  }
  
  if (!exists(x@name, envir = envir, inherits = FALSE)) {
    return(invisible()) # do nothing!
  }
  
  v <- x@name |>
    get(envir = envir, inherits = FALSE)
  
  paste(
    v |>
      names() |> # len0-name compatible!!
      fmtURL(fmt = 'https://youtu.be/%s', text = x@text1),
    v |>
      fmtURL(fmt = x@fmt, text = x@text2, ...)
  ) |>
    assign(x = 'author', value = _, envir = envir)
  rm(list = x@name, envir = envir)
  return(invisible())
  
}



#' @rdname youtubeRecipe-class
#' @param e1,e2 see **Usage**
#' @aliases +,list,youtubeRecipe-method
#' @export
setMethod(f = '+', signature = signature(e1 = 'list', e2 = 'youtubeRecipe'), definition = \(e1, e2) {
  e1 |>
    within.list(expr = {
      e2 |>
        format.youtubeRecipe()
    })
})
# For the use of \link[base]{Reduce}, we do **not** need to define `+.youtubeRecipe.list`.


