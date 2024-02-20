download_cpi_file <- function(file_path_name) {

    cpi_source <- "https://www.ons.gov.uk/file?uri=/economy/inflationandpriceindices/datasets/consumerpriceinflation/current/consumerpriceinflationdetailedreferencetables.xls"

    if(!file.exists(file_path_name)) {
        download.file(cpi_source, file_path_name, "auto", quiet = FALSE, mode = "wb")
    }

    while(!file.exists(file_path_name)) {
        Sys.sleep(0.5)
    }
}