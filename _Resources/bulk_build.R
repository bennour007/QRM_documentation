

builders <- list.files(path =  here::here("exercises"), pattern = "build.R", recursive = T)

purrr::walk(
  builders, #[4:10], 
  ~ source(paste0("exercises/", .x))
)
