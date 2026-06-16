$days = 365

1..$days | ForEach-Object {

    $date = (Get-Date).AddDays(-$_)

    $weekday = $date.DayOfWeek

    # วันเสาร์อาทิตย์ commit น้อย
    if ($weekday -eq "Saturday" -or $weekday -eq "Sunday") {
        $commitCount = Get-Random -Minimum 0 -Maximum 3
    }
    else {
        $commitCount = Get-Random -Minimum 1 -Maximum 8
    }

    1..$commitCount | ForEach-Object {

        Add-Content activity.txt "$(Get-Random)"

        git add activity.txt

        $hour = Get-Random -Minimum 8 -Maximum 22
        $minute = Get-Random -Minimum 0 -Maximum 59

        $commitDate = Get-Date `
            -Year $date.Year `
            -Month $date.Month `
            -Day $date.Day `
            -Hour $hour `
            -Minute $minute `
            -Second 0

        $env:GIT_AUTHOR_DATE = $commitDate.ToString("yyyy-MM-dd HH:mm:ss")
        $env:GIT_COMMITTER_DATE = $env:GIT_AUTHOR_DATE

        git commit -m "Update $(Get-Random)" | Out-Null
    }
}

Write-Host "Finished!"