library(tidyverse)
data_raw<- read.csv(file.choose())
data_raw
glimpse(data_raw)
cleaned_fruit_data_raw<- data_raw %>%  rename_with(~gsub('[\\.]','_',.x))
cleaned_fruit_data_raw
glimpse(cleaned_fruit_data_raw)
final_fruit_data<-cleaned_fruit_data_raw %>% distinct() %>%
  mutate(
    Quantity_Sold__kg_ = as.integer(Quantity_Sold__kg_),
    Sale_Price = as.integer(Sale_Price),
    Quantity_Purchased__kg_ = as.integer(Quantity_Purchased__kg_),
    Purchase_Price = as.numeric(Purchase_Price)
    
  ) %>% filter(Quantity_Sold__kg_ > 0 & Quantity_Sold__kg_ > 0 
               & Purchase_Price > 0 & Quantity_Purchased__kg_ > 0) %>%
  group_by(Buyer_ID) %>%
  summarise(
    Total_Sales_Amount = sum(Quantity_Sold__kg_ * Sale_Price),
    Total_Purchase_Amount = sum(Quantity_Purchased__kg_ * Purchase_Price),
    Total_Product = n(),
    .groups = 'drop'
    
    
  ) %>% arrange(desc(Total_Sales_Amount))
final_fruit_data
write.csv(final_fruit_data,'fruit_sales(folder)_fruitsales_1B_data',
          row.names = FALSE)
getwd()

  
  
  
  
  
  