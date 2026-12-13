# https://adventofcode.com/2026/day/1 

# example input
$in = Get-Content -Path .\exampleinput.txt

# puzzle input
$in = Get-Content -Path .\input.txt

## get the three numbers that appear most and multiply them

[int[]]$topThreeLeastOccurances = $in 
    | Group-Object 
    | Sort-Object -Property Count
    | Select-Object -First 3 -Skip 1
    | Select-Object -ExpandProperty Name

$topThreeLeastOccurances[0] * $topThreeLeastOccurances[1] * $topThreeLeastOccurances[2]
