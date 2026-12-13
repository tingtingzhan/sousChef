

rm(list = ls(all.names = TRUE))

'./inst/extR_sysdata' |>
  list.files(path = _, pattern = '^sysdata_', full.names = TRUE) |>
  lapply(FUN = source)

save.image(file = './R/sysdata.rda', compress = 'xz')
rm(list = ls(all.names = TRUE))
