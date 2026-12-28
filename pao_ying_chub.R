## Homework 1: Pao Ying Chub (Rock-Paper-Scissors) Game ✊✌️🖐️
## Concepts used: Functions, Control Flow (while, if-else, break), Vectors, sample(), readline()

pao_ying_chub <- function(max_games = 8) {
  print("=== Welcome to Pao Ying Chub ✊✌️🖐️ ===")
  print("Instructions: Type 'h' for Hammer ✊, 's' for Scissor ✌️, 'p' for Paper 🖐️, or 'q' to Quit.")
  
  ## Initialize game counter, scores, and hand emoji mapping
  game <- 0
  score <- c(win = 0, tie = 0, loss = 0)
  hands <- c("h", "s", "p")
  hand_emoji <- c(h = "✊", s = "✌️", p = "🖐️")
  
  ## Keep the game running up to max_games (default 8 games, counting by 1)
  while (game < max_games) {
    print(paste("--- Game", game + 1, "of", max_games, "---"))
    user <- tolower(readline("Choose your hand (h = ✊, s = ✌️, p = 🖐️, or q = quit): "))
    
    ## Exit early if user wants to quit
    if (user == "q" || user == "quit" || user == "exit") {
      print("You ended the game early. 👋")
      break
    }
    
    ## Validate user input
    if (!(user %in% hands)) {
      print("Invalid choice! Please enter 'h' (✊), 's' (✌️), 'p' (🖐️), or 'q'.")
      next
    }
    
    ## Computer randomly selects a hand
    comp <- sample(hands, 1)
    print(paste("You chose:", hand_emoji[user], "| Computer chose:", hand_emoji[comp]))
    
    ## Determine the winner using if-else logic
    if (user == comp) {
      print("Result: It's a Tie! 🤝")
      score["tie"] <- score["tie"] + 1
    } else if (
      (user == "h" & comp == "s") |
      (user == "s" & comp == "p") |
      (user == "p" & comp == "h")
    ) {
      print("Result: You Win! 🎉")
      score["win"] <- score["win"] + 1
    } else {
      print("Result: You Lose! 😅")
      score["loss"] <- score["loss"] + 1
    }
    
    ## Increment game counter by 1
    game <- game + 1
  }
  
  ## Final game summary
  print("=========================================")
  print(paste("Total games played:", game))
  print(paste("Wins:", score["win"], "| Ties:", score["tie"], "| Losses:", score["loss"]))
  
  if (score["win"] > score["loss"]) {
    print("Overall Result: Congratulations, you beat the computer! 🏆✊✌️🖐️")
  } else if (score["win"] < score["loss"]) {
    print("Overall Result: Computer wins overall. Better luck next time! ✊✌️🖐️")
  } else {
    print("Overall Result: Overall Tie! ✊✌️🖐️")
  }
  
  return(score)
}

## Uncomment the line below to play the game in console:
# pao_ying_chub()
