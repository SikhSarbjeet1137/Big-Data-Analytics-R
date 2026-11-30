# PRACTICAL 2 - PLAYER INFORMATION MANAGEMENT

# Create player dataset
players <- data.frame(
  Name = c("Messi", "Ronaldo", "Neymar", "Mbappe", "Salah"),
  Team = c("Inter Miami", "Al Nassr", "Santos", "Real Madrid", "Liverpool"),
  Matches = c(30, 28, 25, 32, 29),
  Goals = c(25, 22, 15, 28, 20)
)

# Save data into CSV
write.csv(players, "players.csv", row.names = FALSE)

# Read CSV file
players <- read.csv("players.csv")

# Display all players
print(players)

# Search player by name
player_name <- readline("Enter Player Name: ")

print(subset(players, Name == player_name))

# Find highest goal scorer
top_scorer <- players[which.max(players$Goals), ]

cat("Highest Goal Scorer:\n")
print(top_scorer)

# Calculate average goals by team
team_average <- aggregate(
  Goals ~ Team,
  data = players,
  FUN = mean
)

print(team_average)

# Update a player's goals
update_name <- readline("Enter player name to update: ")
new_goals <- as.numeric(readline("Enter updated goals: "))

players$Goals[players$Name == update_name] <- new_goals

# Save updated CSV̥
write.csv(players, "players.csv", row.names = FALSE)

cat("Updated Player Data:\n")
print(players)