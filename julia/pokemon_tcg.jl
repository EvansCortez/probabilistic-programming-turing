#Pokemon TCG Simulator
#Written By Joseph Picarella and Evans Cortez
using Random



const PACK_SIZE = 10

# creates all the rarities possible in the packs

rarities = ["Common", "Uncommon", "Rare", "Double Rare", "Illustration Rare", "Ultra Rare", "Special Illustration Rare", "Hyper Rare", "ACE SPEC Rare", "Shiny Rare"]

# Probability percentages
probabilities = [48.0, 25.0, 15.0, 5.0, 3.0, 1.5, 1.0, 0.5, 0.7, 0.3]

#creates a database hashtable to map rarities to various pokemon

pokemon_cards = Dict(

    "Common" => ["Pikachu", "Caterpie", "Pidgey", "Rattata", "Charmander", "Squirtle", "Bulbasaur", "Eevee"],

    "Uncommon" => [ "Charmeleon", "Haunter", "Kadabra", "Dragonair", "Wartortle", "Ivysaur"],

    "Rare" => ["Gengar", "Snorlax", "Lapras","Arcanine", "Dragonite", "Gyarados"],

    "Double Rare" => ["Charizard ex", "Mew ex","Gardevoir ex", "Miraidon ex"],

    "Illustration Rare" => ["Pikachu", "Magikarp","Gardevoir", "Larvitar"],

    "Ultra Rare" => ["Mewtwo", "Lugia","Rayquaza", "Giratina"],

    "Special Illustration Rare" => ["Charizard ex", "Greninja ex","Pikachu ex"],

    "Hyper Rare" => ["Pikachu ex", "Charizard ex","Miraidon ex"],

    "ACE SPEC Rare" => ["Prime Catcher", "Master Ball","Hero's Cape"],

    "Shiny Rare" => ["Shiny Charizard", "Shiny Pikachu","Shiny Gyarados" ]
)

#This rolls a random rarity from the groups of rarities

function random_rarity()

    roll = rand() * sum(probabilities)

    cumulative = 0.0

    for i in eachindex(rarities)

        cumulative += probabilities[i]

        if roll < cumulative
            return rarities[i]
        end

    end

    return rarities[end]

end

#function to draw one card with a rarity and pokemon associated with it.

function draw_card()

    # Determines the card rarity
    rarity = random_rarity()

    # Chooses a Pokemon from rarity category
    pokemon = rand(pokemon_cards[rarity])

    return (
        pokemon = pokemon,
        rarity = rarity
    )

end

# Opens the pack and loops through picking a card for each

function open_pack()

  
    println("Pokemon pack\n")
   

    pack = []

    for i in 1:PACK_SIZE

        card = draw_card()

        push!(pack, card)

        println("Card $i: $(card.pokemon) | $(card.rarity)")

    end

  

    return pack

end

#Displays the the rarities pulled within the pack

function display_statistics(pack)

    println("\n Stats of pack opened\n")

    for rarity in rarities

        count = sum(card.rarity == rarity for card in pack)

        if count > 0
            println("$rarity: $count")
        end

    end

    
    println("Cards pulled: $(length(pack))")
 

end

#Simulation for 10000 packs opened 

function simulate_packs(number_of_packs)

    total_cards = Dict(rarity => 0 for rarity in rarities)

    for i in 1:number_of_packs

        for j in 1:PACK_SIZE

            card = draw_card()

            total_cards[card.rarity] += 1

        end

    end

    println("\nResults\n")

    println("Amount of packs opened: $number_of_packs")

    println("Total amount of cards: $(number_of_packs * PACK_SIZE)")



    for rarity in rarities

        actual = total_cards[rarity]

        percentage = actual /
            (number_of_packs * PACK_SIZE) * 100 #determines the percentage of the rarity obtained

        println("$rarity: $(round(percentage, digits=2))%")

    end

    

end

#main program that displays the pack, stats, and simulation

function main()

    
    println("Pokemon Card Game Simulator\n")
    

    # Open one booster pack
    pack = open_pack()

    # Display results
    display_statistics(pack)

    # Simulate 10,000 booster packs
    simulate_packs(10000)

end


main()



# ------------------------------------------------------------
# THE PROBABILISTIC MODEL (same as coin.jl, new data)
# Written by: Evans Cortez
# ------------------------------------------------------------
 @model function pokemon_model(y)
    # PRIOR: p could be anything from 0 to 1
    p ~ Beta(1, 1)

    # DATA: each card is rare with chance p
    # (check_args=false skips a false alarm at p = 1.0)
    for i in eachindex(y)
        y[i] ~ Bernoulli(p; check_args=false)
    end
end

# ------------------------------------------------------------
# USE THE MODEL: can it find the true probability?
# Written by: Evans Cortez
# ------------------------------------------------------------