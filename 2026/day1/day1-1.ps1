# https://adventofcode.com/2026/day/1 

# example input
$in = Get-Content -Path .\exampleinput.txt

# puzzle input
$in = Get-Content -Path .\input.txt

## get the three numbers that appear most and multiply them

[int[]]$topThreeMostOccurances = $in 
    | Group-Object 
    | Sort-Object -Property Count -Descending 
    | Select-Object -First 3 
    | Select-Object -ExpandProperty Name

$topThreeMostOccurances[0] * $topThreeMostOccurances[1] * $topThreeMostOccurances[2]
