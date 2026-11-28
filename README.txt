# Dear Data Project 2026 by Sulaiman Bahloul 

# The data captured for this project is extracted from an Online Competitive Game.

# DATA CONTEXT:
# 2 teams, Ally and an Enemy team, both composed of 6 players each compete to win.
# The game features two chats, a team chat and an 'All' chat. 
# "Toxicity" refers to Anti-social behaviour that can be seen in game via the following actions:
    # - Intentionally trying to lose or disadvantage their team 
    # - Writing inappropriate or insulting comments, not necessarily directed at players
    # - Taunting behaviour such as using built in game features to disrupt enemies/allies

# RECORDED DATA:
# Toxicity Level - 4 levels to categorise the toxicity displayed
    # Low-None, Apparent, Consistent, High
# Win / Loss - Whether I won or lost the match
# Ranked vs Casual - Whether the match contributes to a tier system, or has no stakes
# Number of Premades - How many people in the team I played with that I know 
# Toxicity on Which Team - Whether neither, ally, enemy or both teams had toxicity present
# My Performance - How well I believed I played
    # Terrible, Mediocre, Good, Great

# DATA REPRESENTATION:
# The current concept is that each match is represented as a "Room" in a New York inspired city.
# The goal is that the user is able to view and distinguish different details about each Room visually between districts.
# There are 5 'districts' users can access. There is a Day and Night mode. You are able to zoom into a Room. 
    # Data is represented through different visual aspects of the Rooms, times the "Rooms" are occupied, and what district the room is in:
    # Number of Guests -> No. of Premades
    # District -> My Performance
    # Level of Room Chaos -> Toxicity Level
    # Day or Night -> Win vs Loss
    # Football Team Support -> Toxicity on Which Team
