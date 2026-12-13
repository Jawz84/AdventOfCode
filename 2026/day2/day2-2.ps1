# https://adventofcode.com/2026/day/2 

# example input
$in = Get-Content -Path .\example2.txt

# puzzle input
$in = Get-Content -Path .\input.txt

$in = $in | Where-Object {$_ -ne ''}

$wpOrder = "roygbv"

function convertProgramToNumeric([string]$program) {
    $arr = $program.ToCharArray()
    foreach ($char in $arr) {
        switch ($char) {
            'r' {1}
            'o' {6}
            'y' {5}
            'g' {4}
            'b' {3}
            'v' {2}
        }
    }
}

function convertProgramToChars([int[]]$numeric) {
    foreach ($num in $numeric) {
        switch ($num) {
            1 {'r'}
            2 {'v'}
            3 {'b'}
            4 {'g'}
            5 {'y'}
            6 {'o'}
        }
    }
}


foreach ($program in $in) {
    $position = 'r'
    $totalDist = 0
    $program = convertProgramToNumeric $program
    $program = $program | Sort-Object
    $program = convertProgramToChars $program

    foreach ($i in $program) {
        $s = $wpOrder.IndexOf($position)
        $n = $wpOrder.IndexOf($i)
        $dist = $n - $s
        if ($dist -lt 1) {$dist+= 6}
        $position = $i
        $totalDist = $totalDist + $dist
    }
    $totalDist 
}


# correct = 32, 33, 55, 103