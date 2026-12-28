## Homework 2: Pizza Ordering System 🍕🛒
## Concepts used: Variables, Data Types, Data Frame, Named Vectors, Control Flow (while, if-else, break), Functions

pizza_order <- function() {
  print("=== 🍕 Welcome to R Sprint Pizza & Fast Food! 🛒 ===")
  customer_name <- readline("What is your name: ")
  print(paste("Hello,", customer_name, "! Here is our 🍕 menu:"))
  
  ## Menu stored in a Data Frame and Named Vector for prices
  prices <- c(pizza = 20, burger = 10, fries = 5, coke = 3)
  menu_df <- data.frame(
    id = 1:4,
    item = names(prices),
    price = as.numeric(prices)
  )
  print(menu_df)
  
  ## Track quantities ordered and running total
  order_qty <- c(pizza = 0, burger = 0, fries = 0, coke = 0)
  total_price <- 0
  
  ## Ordering loop
  while (TRUE) {
    choice <- tolower(readline("🛒 Enter item name (pizza/burger/fries/coke) or 'done' to checkout: "))
    
    ## Exit ordering loop when user is done
    if (choice == "done" || choice == "q" || choice == "exit") {
      break
    }
    
    ## Allow selecting by menu ID (1-4) or item name
    if (choice %in% as.character(menu_df$id)) {
      choice <- menu_df$item[as.numeric(choice)]
    }
    
    if (!(choice %in% names(prices))) {
      print("Item not on the menu! Please choose pizza 🍕, burger, fries, coke, or 'done'.")
      next
    }
    
    ## Ask for quantity
    qty <- as.numeric(readline(paste("🛒 How many", choice, "would you like: ")))
    if (is.na(qty) || qty <= 0) {
      print("Please enter a valid positive number.")
      next
    }
    
    ## Update order and total price
    item_cost <- prices[choice] * qty
    order_qty[choice] <- order_qty[choice] + qty
    total_price <- total_price + item_cost
    
    print(paste("🛒 Added", qty, choice, "- Subtotal: $", item_cost, "| Current Cart Total: $", total_price))
  }
  
  ## Check if customer ordered anything
  if (total_price == 0) {
    print("🛒 Your cart is empty. Thank you for visiting! 🍕")
    return(invisible(NULL))
  }
  
  ## Order Summary
  print("=========================================")
  print(paste("🛒 Order Summary for:", customer_name, "🍕"))
  summary_df <- data.frame(
    item = names(order_qty),
    quantity = as.numeric(order_qty),
    unit_price = as.numeric(prices),
    line_total = as.numeric(order_qty * prices)
  )
  print(summary_df[summary_df$quantity > 0, ])
  print(paste("🛒 Total Amount Due: $", total_price))
  print("=========================================")
  
  ## Payment Processing
  while (TRUE) {
    payment <- as.numeric(readline(paste("Please enter payment amount ($", total_price, " due): ", sep = "")))
    
    if (is.na(payment)) {
      print("Invalid input! Please enter a numeric amount.")
    } else if (payment < total_price) {
      shortfall <- total_price - payment
      print(paste("Insufficient payment! You still need $", shortfall, ". Please enter the full amount."))
    } else {
      change <- payment - total_price
      print(paste("Payment received: $", payment))
      print(paste("Change returned: $", change))
      print(paste("🍕 Thank you for your order,", customer_name, "! Enjoy your meal! 🛒"))
      break
    }
  }
  
  return(summary_df[summary_df$quantity > 0, ])
}

## Uncomment the line below to run the ordering system in console:
# pizza_order()
