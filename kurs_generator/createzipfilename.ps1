$knownKursHash = @{
    "offer-entry.html" = 1
    "offer-intro.html" = 2
    "offer-sharp2.html" = 3
    "offer-sharp1.html" = 4
    "offer-js.html" = 5
    "offer-python1.html" = 6
}

$foundKursHash = @{}

$htmlFiles = Get-ChildItem offer*.html
foreach ($htmlFile in $htmlFiles) {
    # Write-Host "Generated Accordion $($htmlFile.Name)"
    # Write-Host $htmlFile ": " $knownKursHash[$htmlFile.Name]
    
    if($knownKursHash.ContainsKey($htmlFile.Name)) {
        $kursId = $knownKursHash[$htmlFile.Name]
        #Write-Host $htmlFile.Name ": OK" $kursId
        $foundKursHash.Add($kursId, $htmlFile)
    }
    else {
        Write-Host "Error: $($htmlFile.Name) is not known. Please add it to knownKursHash." -ForegroundColor Red -BackgroundColor Yellow
        Exit 1
    }
}

Write-Host "Found the following active courses. Please select."
$sortedKeys = $foundKursHash.keys | Sort-Object

# Write-Host $sortedKeys

foreach($kursId in $sortedKeys)
{
    Write-Host $kursId ($foundKursHash[$kursId]).Name
}
Write-Host
$selected = Read-Host -Prompt "Select"
Write-Host "Selected: " $selected

$selectedFile = $foundKursHash[[int]$selected]

Write-Host $selectedFile

$regex = "<div class=`"accordion`" id=`"(\w{2,3}-(\d{8}))`">"

foreach($line in Get-Content -Path $selectedFile) 
{
    if($line -match $regex)
    {
        # Write-Output $line
        # Write-Output $Matches
        # Write-Output $Matches[1]
        $rawDate = $Matches[2]
        $courseId = $Matches[1]

        $day = $rawDate.Substring(0, 2)
        $month = $rawDate.Substring(2, 2)
        $year = $rawDate.Substring(4, 4)

        # Write-Output "dd" $day
        # Write-Output "mm" $month
        # Write-Output "yyyy" $year

        Write-Output "Course start: $day.$month.$year Course Id: $courseId" 
        Write-Output ""
    }
}

