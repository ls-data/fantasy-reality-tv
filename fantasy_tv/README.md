# fantasy-reality-tv


Basic functionality:

Players:
- Players can login with their email and a password
- A player can create a league
- A player can send invites to their leagues to other players
- A player can receive an invite to a league and accept or deny it
- Players can have candiates of the show in their roster
- A player gets the points for all the candidates they have on their roster


Leagues:
- Players create leagues and can invite other players into their league
- A leauge has a logo and a type (which reflect a reality tv show)
- A league can be started with a fixed set of players after they all have been invited
- A league has 3 phaes: 
    - Preperation-phase: waiting for players to be invited
    - Draft: After the league has started by the owner of the league a draft starts where all players in the league can pick candiates from the pool of candidates related to the type of league
    - Playing phase: The owner of the league awards points to candidates
- A league has a set of candidates
- A league has awards candidates points, based on the input of the leagues owner

Candiates:
- A candidate comes with a name and a pictures
- A candiate has points, starting at 0


Screens in the App:
Player specific:
- Players can create new leages of check the leagues they are part of
League-specific:
- If you are the owner of the league you can award points to candidates
- There is a leaderboard to show all players in the league, their points and their ranking amongst other players
- A player can check their own candidates 




Future plans:
# Trading:
- Allow trading of candidates between players within a league
- A trade will be propsed by one player, offering one or more of his own candiates and asking for one or more candidates of anoter player
- The other player will then receive the offer and can accept or deny it

# Candidates leaving
- A league can mark candidates as no-longer-part-of-the-show. At that point the players can then fill up their roster from the waiver

# Waiver
- Players can switch candidates from their team with the left over candidates not picked during the inital draft phase

# Player pairing matchups:
- A leauge will involve a list of matches between two players
- A league type will come with a fixed number of shows 
- When the league starts the players will be randomly paired so that for every show two players are matched with each other, while each pairing should happen equally often
- Instead of candidates points directly transfering to player points only the sum of all candidate points in the respective players rosters during a pairring are compared to determine a winner of the show
- The winning player of a show gets two player points, while a draw gives both players a single point

# Admin points
- Instead of the league owners adding the points manually a system admin adds the points for all leagues of a specific type

# Rules
- Leagues have a set of leagues explaining the point system

