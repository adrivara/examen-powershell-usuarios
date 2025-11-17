whoami


Import-Module Microsoft.PowerShell.LocalAccounts

New-LocalGroup -Name "Trabajadores" -Description "Grupo de trabajadores"
New-LocalGroup -Name "Responsables" -Description "Grupo de responsables"

$passwordTrabajadores = ConvertTo-SecureString "Contra.Trabajador1!" -AsPlainText -Force
$passwordResponsables = ConvertTo-SecureString "Contra.Responsable1!" -AsPlainText -Force
$passwordInformatico  = ConvertTo-SecureString "Contra.Informatico1!" -AsPlainText -Force
$passwordNuevo        = ConvertTo-SecureString "Contra.Nuevo1!" -AsPlainText -Force


$expirationDate = (Get-Date).AddYears(1)  

1..5 | ForEach-Object {
    $userName = "Trabajador$_"

    New-LocalUser `
        -Name $userName `
        -Password $passwordTrabajadores `
        -FullName $userName `
        -Description "Usuario $userName" `
        -AccountExpires $expirationDate

    Add-LocalGroupMember -Group "Trabajadores" -Member $userName  
}


"Responsable1","Responsable2" | ForEach-Object {
    $userName = $_

    New-LocalUser `
        -Name $userName `
        -Password $passwordResponsables `
        -FullName $userName `
        -Description "Usuario $userName"

    Add-LocalGroupMember -Group "Responsables" -Member $userName
}

New-LocalUser `
    -Name "Informatico" `
    -Password $passwordInformatico `
    -FullName "Informatico" `
    -Description "Cuenta de informático" `
    -PasswordNeverExpires

Add-LocalGroupMember -Group "Administradores" -Member "Informatico"

New-LocalUser `
    -Name "nuevo_usuario" `
    -Password $passwordNuevo `
    -FullName "nuevo_usuario" `
    -Description "Usuario nuevo_usuario"


Write-Host "=== Miembros del grupo Trabajadores ==="
Get-LocalGroupMember -Name "Trabajadores"

Write-Host "`n=== Miembros del grupo Responsables ==="
Get-LocalGroupMember -Name "Responsables"

Write-Host "`n=== Propiedades de Trabajador1 ==="
Get-LocalUser -Name "Trabajador1" | Format-List *

Write-Host "`n=== Propiedades de Responsable1 ==="
Get-LocalUser -Name "Responsable1" | Format-List *
