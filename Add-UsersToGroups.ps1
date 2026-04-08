# 「ad_users_groups.csv」という名前のCSVファイルからユーザーをそれぞれ指定されたグループに追加するコマンド
Import-Module ActiveDirectory

$csvPath = "C:\work\ad_users_groups.csv"
$users = Import-Csv -Path $csvPath

$domain = "test-domain.local"

foreach ($user in $users) {
    $userName = $user.AccountName
    $groupName = $user.Group

    $adUser = Get-ADUser -Filter { Name -eq $userName } -Server $domain
    $adGroup = Get-ADGroup -Filter { Name -eq $groupName } -Server $domain

    if ($adUser -and $adGroup) {
        Add-ADGroupMember -Identity $adGroup -Members $adUser
        Write-Host "User `$userName has been added to group `$groupName."
    } else {
        Write-Warning "User or group not found: `$userName / `$groupName"
    }
}