# https://adventofcode.com/2026/day/2 

# example input
$in = Get-Content -Path .\exampleinput.txt

# puzzle input
$in = Get-Content -Path .\input.txt

$in = $in | Where-Object {$_ -ne ''}

$wpOrder = "roygbv"

foreach ($program in $in) {
    $position = 'r'
    $totalDist = 0
    foreach ($i in $program.ToCharArray()) {
        $s = $wpOrder.IndexOf($position)
        $n = $wpOrder.IndexOf($i)
        $dist = $n - $s
        if ($dist -lt 1) {$dist+= 6}
        $position = $i
        $totalDist = $totalDist + $dist
    }
    $totalDist 
}


# correct = 16, 11, 30, 35
