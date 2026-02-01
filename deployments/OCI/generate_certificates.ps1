# scripts/oci.ps1

Write-Host "--- Gerador de Chaves OCI para Windows ---" -ForegroundColor Cyan

# 1. Definir caminhos
$privateKey = "./oci_api_key.pem"
$publicKey = "./oci_api_key_public.pem"
$tempKey = "./oci_api_key_temp"

# Limpeza de arquivos antigos se existirem
if (Test-Path $privateKey) { Remove-Item $privateKey }
if (Test-Path $publicKey) { Remove-Item $publicKey }
if (Test-Path $tempKey) { Remove-Item $tempKey }

Write-Host "1. Gerando chave privada RSA 2048 (Formato PEM)..." -ForegroundColor Yellow
# -t rsa: Tipo RSA
# -b 2048: Tamanho
# -m PEM: Força o formato PEM (BEGIN RSA PRIVATE KEY)
# -N '""': Senha vazia
# -f: Caminho do arquivo
& ssh-keygen -t rsa -b 2048 -m PEM -f $tempKey -N '""'

# O ssh-keygen no Windows gera a chave sem extensão. Vamos renomear para .pem
Move-Item -Path $tempKey -Destination $privateKey
if (Test-Path "$tempKey.pub") { Remove-Item "$tempKey.pub" }

Write-Host "2. Convertendo para Chave Pública PKCS#8 (Padrão Oracle)..." -ForegroundColor Yellow
# O Oracle exige especificamente o formato PKCS8 para chaves de API
& ssh-keygen -e -m PKCS8 -f $privateKey | Out-File -FilePath $publicKey -Encoding ascii

if (Test-Path $publicKey) {
    Write-Host "`n[SUCESSO] Chaves geradas com sucesso!" -ForegroundColor Green
    Write-Host "--------------------------------------------------"
    Write-Host "Próximos passos:"
    Write-Host "1. Suba o arquivo: $publicKey no Console da OCI (API Keys)."
    Write-Host "2. Aponte o 'private_key_path' no Terraform para: $privateKey"
    Write-Host "--------------------------------------------------"
    
    # Exibe o início da chave para conferência
    Write-Host "Sua chave pública começa assim:" -ForegroundColor Gray
    Get-Content $publicKey | Select-Object -First 1
} else {
    Write-Host "[ERRO] Falha ao gerar a chave pública." -ForegroundColor Red
}