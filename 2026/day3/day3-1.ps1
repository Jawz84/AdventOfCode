# https://adventofcode.com/2026/day/3 

# example input
$in = Get-Content -Path .\exampleinput.txt

# puzzle input
# $in = Get-Content -Path .\input.txt

$in = $in | Where-Object {$_ -ne ''}

