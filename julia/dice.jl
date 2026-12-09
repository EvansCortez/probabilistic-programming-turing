#Dice roll Created by: Joseph Picarella
using Random
using Plots

function dice_simulation()

    # determins the number of rolls
    num_rolls = 10000

    # Count matching dice
    same_number = 0

    # Stores the results for each number
    matches = zeros(Int, 6)

    # For loop to go through the dice and checks for the same number 
    for i in 1:num_rolls

        die1 = rand(1:6)
        die2 = rand(1:6)

        if die1 == die2
            same_number += 1 #increases the matching counter if the same number is rolled
            matches[die1] += 1
        end
    end

    # This code calculates the probability percentage of rolling the same number
    probability = same_number / num_rolls * 100

    println("Number of matching rolls: ", same_number)
    println("Probability of rolling doubles: ", round(probability, digits=2), "%")

    # This code creates the chart 
    bar(1:6, matches, title = "Probability of Rolling the Same Number", 
    xlabel = "Matching Dice Number",ylabel = "Number of Matches",label = "Matching Rolls",xticks = 1:6)

end

# This calls the function and runs the simulation
dice_simulation()
