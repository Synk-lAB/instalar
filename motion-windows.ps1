# Instala a Synk Motion no Windows. Confere o que o computador ja tem, instala so o que falta e termina sozinho.
# A ferramenta e fechada: so entra quem a Synk convidou. Este arquivo so prepara o computador e chama a instalacao dela.
& {
  $ErrorActionPreference = 'Continue'; $ProgressPreference = 'SilentlyContinue'
  try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}
  $til = [char]0xE3; $ec = [char]0xEA; $oa = [char]0xF3; $aa = [char]0xE1; $ag = [char]0xE0
  function Diz($t) { Write-Host ''; Write-Host $t }
  function Caminho {
    $visto = @{}
    $tudo = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User') + ';' + $env:Path
    $env:Path = ($tudo.Split(';') | Where-Object { $k = $_.Trim().TrimEnd('\').ToLower(); if ($k -and -not $visto[$k]) { $visto[$k] = $true; $true } else { $false } }) -join ';'
  }
  function Tem($n) { [bool](Get-Command $n -ErrorAction SilentlyContinue) }
  function Instala($id, $nome) {
    Diz "Instalando $nome. Se aparecer uma janela pedindo permiss${til}o, clique em Sim."
    winget install --id $id -e --silent --accept-source-agreements --accept-package-agreements | Out-Null
    Caminho
  }
  function NodeServe {
    if (-not (Tem 'npx.cmd')) { return $false }
    $v = "$(node --version 2>$null)".TrimStart('v').Split('.')
    return ([int]$v[0] -gt 22) -or (([int]$v[0] -eq 22) -and ([int]$v[1] -ge 19))
  }
  function AcharPython {
    foreach ($p in 'py', 'python') {
      if (Tem $p) { $v = "$(& $p -c 'import sys;print(sys.version_info>=(3,9))' 2>$null)".Trim(); if ($v -eq 'True') { return $p } }
    }
    return $null
  }
  Diz 'SYNK MOTION - preparando o seu Windows'
  Caminho
  if (-not (Tem 'winget')) { Diz "Falta o Instalador de Aplicativo do Windows. Abra a Microsoft Store, procure por Instalador de Aplicativo, clique em Atualizar e rode este comando de novo."; return }
  if (-not (Tem 'git')) { Instala 'Git.Git' 'o Git' }
  if (-not (NodeServe)) { Instala 'OpenJS.NodeJS.LTS' 'o Node.js' }
  if (-not (Tem 'gh')) { Instala 'GitHub.cli' 'o programa do GitHub' }
  if (-not (AcharPython)) { Instala 'Python.Python.3.12' 'o Python' }
  $py = AcharPython
  if (-not $py -or -not (Tem 'npx.cmd') -or -not (Tem 'gh') -or -not (Tem 'git')) { Diz "Um dos programas ainda n${til}o apareceu. Feche esta janela, abra o PowerShell de novo e rode o mesmo comando."; return }
  gh auth status -h github.com *> $null
  if ($LASTEXITCODE -ne 0) {
    Diz "Agora, a sua conta do GitHub, a mesma que voc${ec} passou para a Synk. Vai aparecer um c${oa}digo: copie, aperte Enter e cole no navegador."
    gh auth login -h github.com -p https -w
    if ($LASTEXITCODE -ne 0) { Diz "A conta n${til}o foi ligada. Rode o mesmo comando de novo."; return }
  }
  gh auth setup-git *> $null
  $lista = "$(gh api user/repository_invitations 2>$null)"
  if ($LASTEXITCODE -eq 0 -and $lista) {
    foreach ($c in ($lista | ConvertFrom-Json)) {
      if ($c.repository.full_name -eq 'Synk-lAB/synk-motion') { gh api -X PATCH "user/repository_invitations/$($c.id)" *> $null; Diz 'Convite da Synk aceito.' }
    }
  }
  gh api repos/Synk-lAB/synk-motion --silent *> $null
  if ($LASTEXITCODE -ne 0) { Diz "A sua conta do GitHub ainda n${til}o tem acesso ${ag} Synk Motion. Mande o seu nome de usu${aa}rio para a Synk e, depois do convite, rode o mesmo comando de novo."; return }
  Diz 'Baixando a Synk Motion'
  $origem = if ($env:SYNK_MOTION_ORIGEM) { $env:SYNK_MOTION_ORIGEM } else { 'Synk-lAB/synk-motion' }
  New-Item -ItemType Directory -Force (Join-Path $env:APPDATA 'npm'), (Join-Path $HOME '.synk-lab\instalacao\synk-motion') | Out-Null
  $diario = Join-Path $HOME '.synk-lab\instalacao\synk-motion\download.txt'
  $alvo = Join-Path $HOME '.claude\skills\synk-motion\scripts\instalar.py'
  foreach ($vez in 1..3) {
    npx.cmd --yes skills add $origem -g -a claude-code -y *> $diario
    $baixou = ($LASTEXITCODE -eq 0) -and (Test-Path $alvo)
    if ($baixou) { break }
    Start-Sleep -Seconds 4
  }
  if (-not $baixou) { Diz "O download da Synk Motion n${til}o terminou. Confira a internet e rode o mesmo comando de novo."; return }
  & $py $alvo
}
