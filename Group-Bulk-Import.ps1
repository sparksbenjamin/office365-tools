param([string]$csv="")

Connect-ExchangeOnline -ShowBanner:$false

Import-CSV $csv | ForEach-Object {
Add-DistributionGroupMember -Identity $_.Group -Member $_.Email
}

Disconnect-ExchangeOnline -Confirm:$false
