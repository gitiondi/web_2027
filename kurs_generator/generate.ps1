# $planung = Import-Csv -Delimiter ";" -Path .\javascript_planung.csv
# $planung | Get-Member;


function GenerateRowAndColumns {
    Param($fileName, $kursType, $kursHash)

    $kursType = "unknown";
    if ($kursHash["MetaData"]["Type"] -eq "JS") {
        $kursType = "JavaScript";
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "IN") {
        $kursType = "Informations Veranstaltung"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "EI") {
        $kursType = "Einstieg in die Programmierung"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "CS1") {
        $kursType = "C# Teil 1"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "CS2") {
        $kursType = "C# Teil 2"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "PY1") {
        $kursType = "Python Teil 1"
    }
    

    # heredoc strings need to be formatted without indent in Powershell to be understood.    
    $rowAndLeftColumn = @"
<!-- content row -->
<div class="row mt-3">
    <!-- col left -->
    <div class="col-md-2 p-3">
        <h3>$($kursType)</h3>
    </div>
    <!-- col main -->
        <div class="col-md-8 p-3 ">
"@
    Write-Host "Generated Row And Columns"
    # Write-Host "$rowAndLeftColumn"
    Out-File -FilePath $fileName -InputObject $rowAndLeftColumn -Encoding utf8
}


function GenerateAccordionHeader {
    Param($fileName, $kursType, $kursHash)

    $max = $kursHash["KursDetails"].Keys | measure -Maximum

    $startDate = [datetime]::parseexact($kursHash["KursDetails"]["1"]["Date"], 'dd.MM.yyyy', $null).ToString('dd.MM.yyyy');
    $endDate = [datetime]::parseexact($kursHash["KursDetails"][$max.Maximum.ToString()]["Date"], 'dd.MM.yyyy', $null).ToString('dd.MM.yyyy');
    # $weekDay = [datetime]::parseexact($kursHash["KursDetails"][$max.Maximum.ToString()]["Date"], 'dd.MM.yyyy', $null).DayOfWeek;
    $culture = New-Object System.Globalization.CultureInfo("de-DE")
    $weekDay = [datetime]::parseexact($kursHash["KursDetails"][$max.Maximum.ToString()]["Date"], 'dd.MM.yyyy', $null).ToString("dddd", $culture)

    $status = $kursHash["MetaData"]["Status"]
    Write-Host "***" + $status
    $statusUi = "unknown";
    if ($kursHash["MetaData"]["Status"] -eq "plan") {
        $statusUi = "geplant";
    }
    elseif ($kursHash["MetaData"]["Status"] -eq "exec") {
        $statusUi = "wird stattfinden";
    }
    elseif ($kursHash["MetaData"]["Status"] -eq "full") {
        $statusUi = "ausgebucht";
    }

$accordionHeader = @"
            <div class="accordion" id="$($kursHash["IDs"]["IdAccordion"])">
            <!-- accordion-item -->
            <div class="accordion-item mb-2">
                <h2 class="accordion-header" id="$($kursHash["IDs"]["IdAccordionHeader"])">
                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                        data-bs-target="#$($kursHash["IDs"]["IdAccordionCollapse"])" aria-expanded="false"
                        aria-controls="$($kursHash["IDs"]["IdAccordionCollapse"])">
                        <h5>$($weekDay) $($startDate) - $($endDate) ($($statusUi)) CHF $($kursHash["MetaData"]["Cost"]).-</h5>
                    </button>
                </h2>
                <div id="$($kursHash["IDs"]["IdAccordionCollapse"])" class="accordion-collapse collapse"
                    aria-labelledby="$($kursHash["IDs"]["IdAccordionHeader"])">
                    <div class="accordion-body">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>Datum</th>
                                    <th>Zeit</th>
                                    <th>Ort</th>
                                </tr>
                            </thead>
                            <tbody>
"@

    Write-Host "Generated Row And Columns"
    Out-File -FilePath $fileName -InputObject $accordionHeader -Append -Encoding utf8
}

function GenerateAccordionItemDetail {
    Param($fileName, $kursDetail)

    # Write-Host "try1: " + $kursDetail["Date"]

$accordionItemDetail = @"
                                    <tr>
                                        <td>$($kursDetail["Date"])</td>
                                        <td>$($kursDetail["StartTime"]) bis $($kursDetail["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
"@

    Out-File -FilePath $fileName -InputObject $accordionItemDetail -Append -Encoding utf8
}

function GenerateAccordionFooter {
    Param($kursHash)

    $kursDescription = "unknown";
    if ($kursHash["MetaData"]["Type"] -eq "JS") {
        $kursDescription = "javascript.html";
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "IN") {
        $kursDescription = ""
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "EI") {
        $kursDescription = "entry.html"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "CS1") {
        $kursDescription = "c-sharp.html"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "CS2") {
        $kursDescription = "c-sharp.html"
    }
    elseif ($kursHash["MetaData"]["Type"] -eq "PY1") {
        $kursDescription = "python.html"
    }

    # Write-Host $kursDescription




$accordionFooter = @"
                                    </tbody>
                                    </table>

                                    <p><a href="$($kursDescription)">Inhalt</a></p>
                                    <!-- <form action="https://docs.google.com/forms/d/e/1FAIpQLSfRYLUt3gBzAlW18MGhCSKHOskKR4tMd8Po6V7v3RXQztFfWw/viewform?usp=sf_link">
                                        <p><input type="submit" value="Anmelden" class="btn btn-primary"/></p>
                                    </form> -->

                                    <!-- <a href="..\downloads\anmeldeformular_schule.pdf" class="btn btn-primary" role="button" download="anmeldeformular_schule.pdf">Anmelden</a> -->
                                    <!-- <a href="courseregister/courseregisterform.html" class="btn btn-primary" role="button">Anmelden</a>  -->
                                    <a href="courseregister/courseregisterform.html?courseId=$($kursHash["MetaData"]["Type"])&courseStartDate=$($kursHash["KursDetails"]["1"]["Date"])" class="btn btn-primary" role="button">Anmelden</a>


                                </div>
                            </div>
                        </div>

"@    

Out-File -FilePath $fileName -InputObject $accordionFooter -Append -Encoding utf8
    
}


function GenerateAccordion {
    Param($fileName, $kursType, $kursHash)

    GenerateAccordionHeader $fileName $kursType $kursHash


    # todo debug
    $keys = $kursHash["KursDetails"].Keys
    $sortedKeys = $keys | Sort-Object

    foreach ($kursDetailKey in $sortedKeys) {
        $kursDetail = $kursHash["KursDetails"][$kursDetailKey]
        GenerateAccordionItemDetail $fileName $kursDetail
    }

    GenerateAccordionFooter $kursHash

    return



    # heredoc strings need to be formatted without indent in Powershell to be understood.    
    $accordion = @"
                <div class="accordion" id="$($kursHash["IDs"]["IdAccordion"])">
                <!-- accordion-item -->
                <div class="accordion-item mb-2">
                    <h2 class="accordion-header" id="$($kursHash["IDs"]["IdAccordionHeader"])">
                        <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse"
                            data-bs-target="#$($kursHash["IDs"]["IdAccordionCollapse"])" aria-expanded="false"
                            aria-controls="$($kursHash["IDs"]["IdAccordionCollapse"])">
                            <h5>$($weekDay) $($startDate) - $($endDate) (Geplant)</h5>
                        </button>
                    </h2>
                    <div id="$($kursHash["IDs"]["IdAccordionCollapse"])" class="accordion-collapse collapse"
                        aria-labelledby="$($kursHash["IDs"]["IdAccordionHeader"])">
                        <div class="accordion-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Datum</th>
                                        <th>Zeit</th>
                                        <th>Ort</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>$($kursHash["1"]["Date"])</td>
                                        <td>$($kursHash["1"]["StartTime"]) bis $($kursHash["1"]["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
                                    <tr>
                                        <td>$($kursHash["2"]["Date"])</td>
                                        <td>$($kursHash["2"]["StartTime"]) bis $($kursHash["2"]["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
                                    <tr>
                                        <td>$($kursHash["3"]["Date"])</td>
                                        <td>$($kursHash["3"]["StartTime"]) bis $($kursHash["3"]["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
                                    <tr>
                                        <td>$($kursHash["4"]["Date"])</td>
                                        <td>$($kursHash["4"]["StartTime"]) bis $($kursHash["4"]["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
                                    <tr>
                                        <td>$($kursHash["5"]["Date"])</td>
                                        <td>$($kursHash["5"]["StartTime"]) bis $($kursHash["5"]["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
                                    <tr>
                                        <td>$($kursHash["6"]["Date"])</td>
                                        <td>$($kursHash["6"]["StartTime"]) bis $($kursHash["6"]["EndTime"])</td>
                                        <td>Online</td>
                                    </tr>
                                    </tbody>
                                    </table>

                                    <p><a href="entry.html">Inhalt</a></p>
                                    <form action="https://docs.google.com/forms/d/e/1FAIpQLSfRYLUt3gBzAlW18MGhCSKHOskKR4tMd8Po6V7v3RXQztFfWw/viewform?usp=sf_link">
                                        <p><input type="submit" value="Anmelden" class="btn btn-primary"/></p>
                                    </form>

                                </div>
                            </div>
                        </div>
"@
    Write-Host "Generated Accordion"
    # Write-Host "$rowAndLeftColumn"
    # Out-File -FilePath $fileName -InputObject $accordion -Append -Encoding utf8
}

function GenerateClosingTags {
    Param($fileName, $kursType, $kursHash)

    # heredoc strings need to be formatted without indent in Powershell to be understood.    
    $closingTags = @"
                    </div>
                </div>
            <!-- col right -->
        <div class="col-md-2 p-3 "></div>
    </div>
<!-- /content row -->        
"@
    Write-Host "Generated Row And Columns"
    # Write-Host "$rowAndLeftColumn"
    Out-File -FilePath $fileName -InputObject $closingTags -Append -Encoding utf8
}

$kursSelectionHash = @{} 
$kursSelectionHash.Add(1, "Intro - Infoveranstatltung");
$kursSelectionHash.Add(2, "Einstieg");
$kursSelectionHash.Add(3, "JavaScript");
$kursSelectionHash.Add(4, "C# Teil 1");
$kursSelectionHash.Add(5, "C# Teil 2");
$kursSelectionHash.Add(6, "Python Teil 1");

Write-Host "Generate Html for ... Please select.";
Write-Host;

$sortedKeys = $kursSelectionHash.keys | Sort-Object

# Write-Host $sortedKeys

foreach($kursId in $sortedKeys)
{
    Write-Host $kursId ($kursSelectionHash[$kursId])
}
Write-Host;

$selected = Read-Host -Prompt "Select"
Write-Host "Selected: " $selected


switch ($selected) {
    1 { $csv = "intro_planung.csv"; $output = "offer-intro.html"; }
    2 { $csv = "einstieg_planung.csv"; $output = "offer-entry.html"; }
    3 { $csv = "javascript_planung.csv"; $output = "offer-js.html"; }
    4 { $csv = "csharp1_planung.csv"; $output = "offer-sharp1.html"; }
    5 { $csv = "csharp2_planung.csv"; $output = "offer-sharp2.html"; }
    6 { $csv = "python_1_planung.csv"; $output = "offer-python1.html"; }
    Default {}
}

$planung = Import-Csv -Delimiter ";" -Path $csv
$fileName = $output

$allKursHash = @{}
ForEach ($item in $planung) { 
    # Write-host $item.Folge
    # Write-host $item.Date
    # Write-host $item.StartTime
    # Write-host $item.EndTime

    if ($item.Folge -eq "1") {
        # Write-host $item;
    
        # clear $kursHash
        $kursHash = @{}
        $kursDetailsHash = @{}

        $idHash = @{}
        $dateNumber = $item.Date.replace('.', '');
        $kursnummer = $item.Type + "-" + $dateNumber;
        $idHash.Add("Kursnummer", $kursnummer);
        $idAccordion = $kursnummer;
        $idHash.Add("IdAccordion", $idAccordion);
        $idAccordionHeader = $idAccordion + "-Header";
        $idHash.Add("IdAccordionHeader", $idAccordionHeader);
        $idAccordionCollapse = $idAccordion + "-Collapse";
        $idHash.Add("IdAccordionCollapse", $idAccordionCollapse);
        $kursHash.Add("Ids", $idHash);
        $metaDataHash = @{}
        $metaDataHash.Add("Type", $item.Type);
        $metaDataHash.Add("Cost", $item.Cost);
        $metaDataHash.Add("Status", $item.Status);
        $kursHash.Add("MetaData", $metaDataHash);

        $kursHash.Add("KursDetails", $kursDetailsHash);

        $allKursHash.Add($kursnummer, $kursHash);

    }
    $kursDetailHash = @{}
    $kursDetailHash.Add("Date", $item.Date);
    $kursDetailHash.Add("StartTime", $item.StartTime);
    $kursDetailHash.Add("EndTime", $item.EndTime);

    $kursDetailsHash.Add($item.Folge, $kursDetailHash);
}


$sortHash = @{}
foreach ($key in $allKursHash.Keys) {
    $kursHash = $allKursHash[$key];
    $startDate = [datetime]::parseexact($kursHash["KursDetails"]["1"]["Date"], 'dd.MM.yyyy', $null).ToString('dd.MM.yyyy')
    $sortHash.Add($startDate, $key)
}
$startDates = $sortHash.Keys;
$sortedStartDates = $startDates | Sort-Object {[System.DateTime]::ParseExact($_, 'dd.MM.yyyy', $null)}


GenerateRowAndColumns $fileName $kursType $kursHash

foreach ($startDate in $sortedStartDates) {
    Write-Host $startDate
    $key = $sortHash[$startDate]
    Write-Host $key
    $kursHash = $allKursHash[$key];
    GenerateAccordion $fileName $kursType $kursHash
}

GenerateClosingTags $fileName $kursType $kursHash


