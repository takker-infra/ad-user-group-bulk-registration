# 「groups.csv」という名前のCSVファイルから複数のグループを作成するコマンド
$csvPath = "C:\work\groups.csv"

$ouPath = "OU=営業部,DC=test-domain,DC=local"

$groups = Import-Csv -Path $csvPath

foreach ($group in $groups) {
    $groupName = $group.GroupName
    $description = $group.Description

    $groupScope = "Global"
    $groupCategory = "Security"

    New-ADGroup -Name $groupName `
        -GroupScope $groupScope `
        -GroupCategory $groupCategory `
        -Path $ouPath `
        -Description $description `
        -SamAccountName $groupName
}