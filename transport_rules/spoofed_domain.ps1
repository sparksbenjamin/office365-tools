$ruleName = "Unverified Sender - No SPF Validation - SELF SPOOFING"
$DOMAIN = @('EXAMPLE.COM')
Connect-ExchangeOnline -ShowBanner:$false
$rule = Get-TransportRule | Where-Object {$_.Identity -contains $ruleName}
if (!$rule) {
    Write-Host "Rule found, updating rule" -ForegroundColor Green
    Set-TransportRule -Identity $ruleName -Priority 1  -Quarantine $True -SenderDomainIs $DOMAIN -RecipientDomainIs $DOMAIN -HeaderContainsMessageHeader "Authentication-Results"`
    -HeaderContainsWords "spf=TempError","spf=PermError","spf=None","spf=Neutral","spf=SoftFail","spf=Fail"`
    -Comments "Rule Created by https://github.com/sparksbenjamin/base-secure-exchange"
    
}
else {
    Write-Host "No Rule found, Creating rule" -ForegroundColor Green
    Set-TransportRule -Identity $ruleName -Priority 1  -Quarantine $True -SenderDomainIs $DOMAIN -RecipientDomainIs $DOMAIN -HeaderContainsMessageHeader "Authentication-Results"`
    -HeaderContainsWords "spf=TempError","spf=PermError","spf=None","spf=Neutral","spf=SoftFail","spf=Fail"`
    -Comments "Rule Created by https://github.com/sparksbenjamin/base-secure-exchange"
}
Disconnect-ExchangeOnline -Confirm:$false
