using Random

# creates a function called roll_dice
function roll_dice()
    die1 = rand(1:6)
    die2 = rand(1:6)
#creates variables for both die of which pick a number between 1 and 6
    total = die1 + die2
    #takes the chosen number values for each die and adds them to recieve the total

    return die1, die2, total 
end


for i in 1:10 #simple julia for loop which rolls the dice 10 times
    die1, die2, total = roll_dice()
#prints results($i is displays the roll number and the $ is used to insert variables)
    println("Roll $i: Die 1 = $die1, Die 2 = $die2, Total = $total")
end
