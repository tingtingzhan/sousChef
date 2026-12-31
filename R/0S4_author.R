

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
#' @export
author <- \(...) {
  new(Class = 'author', ...)
}


#' @importFrom sousChef.utils fmtURL
#' @export
format.author <- \(x, envir = parent.frame(), ...) {
  
  if (!exists(x@name, envir = envir, inherits = FALSE)) return(invisible())
  
  if (length(x@text)) {
    txt <- x@text
  } else {
    if (!exists('author', envir = envir, inherits = FALSE)) stop('user must provide `author`!')
    txt <- get('author', envir = envir, inherits = FALSE)
    if (ansi_has_any(txt)) stop('user must provide plain-character `author`!') 
  }
  
  x@name |>
    get(envir = envir, inherits = FALSE) |>
    fmtURL(fmt = x@fmt, text = txt)

}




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
#' @export
youtube <- \(...) {
  new(Class = 'youtube', ...)
}


#' @importFrom sousChef.utils fmtURL
#' @export
format.youtube <- \(x, envir = parent.frame(), ...) {
  
  if (!exists(x@name, envir = envir, inherits = FALSE)) return(invisible())
  
  x@name |>
    get(envir = envir, inherits = FALSE) |>
    fmtURL(fmt = 'https://youtu.be/%s', text = x@text)
  
}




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
#' @export
youtubeRecipe <- \(...) {
  new(Class = 'youtubeRecipe', ...)
}



#' @importFrom sousChef.utils fmtURL
#' @export
format.youtubeRecipe <- \(x, envir = parent.frame(), ...) {
  
  if (!exists(x@name, envir = envir, inherits = FALSE)) return(invisible())
  
  v <- x@name |>
    get(envir = envir, inherits = FALSE)
  
  paste(
    v |>
      names() |> # len0-name compatible!!
      fmtURL(fmt = 'https://youtu.be/%s', text = x@text1),
    v |>
      fmtURL(fmt = x@fmt, text = x@text2, ...)
  )
  
}


