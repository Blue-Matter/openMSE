.CorePackages <- c("MSEtool", "DLMtool", "SAMtool")

.onAttach <- function(libname, pkgname) {
  attached <- .AttachCore()
  if (isTRUE(getOption("openMSE.quiet"))) return(invisible())
  sections <- Filter(length, list(.AttachMessage(attached$pkgs),
                                  .ConflictMessage(),
                                  attached$banner))
  packageStartupMessage(paste(vapply(sections, paste, character(1), collapse = "\n"),
                              collapse = "\n\n"))
}

# Attach core packages quietly; capture the MSEtool banner for printing last
.AttachCore <- function() {
  todo <- .CorePackages[!paste0("package:", .CorePackages) %in% search()]
  banner <- NULL
  for (pkg in todo) {
    withCallingHandlers(
      library(pkg, character.only = TRUE, warn.conflicts = FALSE),
      packageStartupMessage = function(m) {
        if (pkg == "MSEtool") banner <<- trimws(conditionMessage(m), "right")
        invokeRestart("muffleMessage")
      }
    )
  }
  list(pkgs = todo, banner = banner)
}

.AttachMessage <- function(pkgs) {
  if (!length(pkgs)) return(NULL)
  versions <- vapply(pkgs, \(p) as.character(utils::packageVersion(p)), character(1))
  c(cli::rule(left = cli::style_bold("Attaching packages"), width = 60),
    paste(cli::col_green(cli::symbol$tick), cli::col_blue(format(pkgs)),
          cli::ansi_align(versions, width = max(nchar(versions)))))
}

.ConflictMessage <- function() {
  conflicts <- .Conflicts()
  if (!nrow(conflicts)) return(NULL)
  winner <- paste0(cli::col_blue(conflicts$pkg), "::", cli::col_green(paste0(conflicts$name, "()")))
  c(cli::rule(left = cli::style_bold("Conflicts"), width = 60),
    paste(cli::col_red(cli::symbol$cross), winner, "masks", conflicts$masked))
}

# Names exported by openMSE packages that mask a different object elsewhere on the search path
.Conflicts <- function() {
  ours <- c(.CorePackages, "openMSE")
  envs <- grep("^package:", search(), value = TRUE)
  objs <- lapply(envs, ls)
  names(objs) <- sub("^package:", "", envs)
  where <- split(rep(names(objs), lengths(objs)), unlist(objs, use.names = FALSE))
  where <- where[lengths(where) > 1 & vapply(where, \(p) p[1] %in% ours, logical(1))]
  rows <- lapply(names(where), function(name) {
    pkgs <- where[[name]]
    top <- get(name, envir = as.environment(paste0("package:", pkgs[1])))
    if (methods::is(top, "genericFunction")) return(NULL)
    masked <- Filter(\(p) !identical(top, get(name, envir = as.environment(paste0("package:", p)))),
                     pkgs[-1])
    if (!length(masked)) return(NULL)
    data.frame(pkg = pkgs[1], name = name,
               masked = paste0(masked, "::", name, "()", collapse = ", "))
  })
  out <- do.call(rbind, rows)
  if (is.null(out)) data.frame(pkg = character(), name = character(), masked = character()) else out
}

# Core packages are attached in .onAttach; reference them so R CMD check sees the Imports used
.UseCoreImports <- function() {
  MSEtool::runMSE
  DLMtool::AvC
  SAMtool::SCA
}
