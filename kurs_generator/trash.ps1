function ParameterTest {
    Param($fileName, $kursType, $kursHash)

    # heredoc strings need to be formatted without indent in Powershell to be understood.    
    Write-Host "fileName: $fileName"
    Write-Host "kursType: $kursType"
    Write-Host "kursHash: $kursHash"
}



function DoSomething {
    Param($hashParam)

    foreach ($h in $hashParam.Keys) {
        Write-Host "$($h) : $($hashParam[$h])"
    }

    Write-Host "Guguseli"
}

$hash = @{
    'About Arcane Code'            = 'http://arcanecode.me'
    'ArcaneCode Blog'              = 'https://arcanecode.com'
    'ArcaneCode RedGate Articles'  = 'http://arcanecode.red'
    'ArcaneCode Github Repository' = 'http://arcanerepo.com'
}


# if ($args.Count -ne 2 ) {
#     Write-Host "Number of arguments $($args.Count) is wrong."
#     Write-Host "Param 1: csv file"
#     Write-Host "Param 2: output file"
#     Exit 1
# }

# $csv = $args[0]
# $output = $args[1]

# Write-Host "csv file: $csv"
# Write-Host "output file: $output"


# write-host "There are a total of $($args.count) arguments"
# for ( $i = 0; $i -lt $args.count; $i++ ) {
#     write-host "Argument    $i is $($args[$i])"
# } 


$startDate = [datetime]::parseexact("12.03.2023", 'dd.MM.yyyy', $null)
Write-Host $startDate.ToString("dddd")