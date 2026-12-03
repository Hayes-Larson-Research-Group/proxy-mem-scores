# Write a function to read HRS .DA files into R
read_da = function(data, dict) {
  # Specify paths for data and dictionary files as inputs
  # Read the dictionary file
  df.dict <- read.table(dict, skip = 1, fill = TRUE, stringsAsFactors = FALSE)
  
  # Set column names for dictionary dataframe
  colnames(df.dict) <- c("col.num", "col.type", "col.name", "col.width", "col.lbl")
  
  # Remove last row which only contains a closing }
  df.dict <- df.dict[-nrow(df.dict),]
  
  # Select only first five columns which hold data
  df.dict <- df.dict[,1:5]
  
  # Extract numeric value from column width field
  df.dict$col.width <- as.integer(sapply(df.dict$col.width, gsub, pattern = "[^0-9\\.]", replacement = ""))
  
  # Convert column types to format to be used with read_fwf function
  df.dict$col.type <- sapply(df.dict$col.type, 
                             function(x) ifelse(x %in% c("int","byte","long"), "i", 
                                                ifelse(x == "float","n", ifelse(x == "double", "d", "c"))))
  
  # Filter out any col.width = NA
  df.dict = df.dict %>% filter(!is.na(col.width))
  
  # Read the data file into a dataframe
  df <- read_fwf(file = data, fwf_widths(widths = df.dict$col.width, col_names = df.dict$col.name), 
                 col_types = paste(df.dict$col.type, collapse = ""))
  
  # Add column labels to headers
  attributes(df)$variable.labels <- df.dict$col.lbl
  
  return(df)
}