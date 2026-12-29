#!/bin/bash
# Instala a Synk Motion no Mac. Confere o que o computador já tem, instala só o que falta e termina sozinho.
# A ferramenta é fechada: só entra quem a Synk convidou. Este arquivo só prepara o computador e chama a instalação dela.
principal() {
  diz() { printf '\n%s\n' "$1"; }
  para() { printf '\n%s\n' "$1"; exit 1; }
  [ "$(uname)" = "Darwin" ] || para "Este comando é para Mac. No Windows, use o outro comando, no PowerShell."
  diz "SYNK MOTION · preparando o seu Mac"
  export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$PATH" HOMEBREW_NO_ENV_HINTS=1 HOMEBREW_NO_AUTO_UPDATE=1
  node_serve() { command -v npx >/dev/null 2>&1 && node -e 'const [a,b]=process.versions.node.split(".").map(Number);process.exit(a>22||(a===22&&b>=19)?0:1)' 2>/dev/null; }
  if [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" != 1 ]; then      # Mac Intel: o Homebrew não tem mais os programas prontos para ele e montaria um por um, por horas
    falta=""; node_serve || falta=" Node.js"; for p in gh uv ffmpeg; do command -v "$p" >/dev/null 2>&1 || falta="$falta $p"; done
    [ -z "$falta" ] || para "Este Mac tem processador Intel, e nele falta instalar:$falta. A instalação automática levaria horas. Mande um print desta tela para a Synk, que ajuda você a instalar por outro caminho."
  fi
  if ! command -v brew >/dev/null 2>&1; then
    diz "Primeiro, o Homebrew, que instala os programas no Mac. Ele pede a senha do computador. Enquanto você digita, ela não aparece na tela: é normal. Digite e aperte Enter."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || para "O Homebrew não terminou. Rode o mesmo comando de novo."
    for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
      if [ -x "$b" ]; then
        eval "$("$b" shellenv)"
        grep -qs "brew shellenv" "$HOME/.zprofile" || printf '\neval "$(%s shellenv)"\n' "$b" >> "$HOME/.zprofile"
      fi
    done
  fi
  node_serve || { diz "Instalando o Node.js"; brew install -q node >/dev/null 2>&1; hash -r; node_serve || para "O Node.js não ficou pronto. Rode o mesmo comando de novo."; }
  command -v gh >/dev/null 2>&1 || { diz "Instalando o programa do GitHub"; brew install -q gh >/dev/null 2>&1; }
  if ! gh auth status -h github.com >/dev/null 2>&1; then
    diz "Agora, a sua conta do GitHub, a mesma que você passou para a Synk. Vai aparecer um código: copie, aperte Enter e cole no navegador."
    gh auth login -h github.com -p https -w || para "A conta não foi ligada. Rode o mesmo comando de novo."
  fi
  gh auth setup-git >/dev/null 2>&1
  convite="$(gh api user/repository_invitations --jq '.[]|select(.repository.full_name|ascii_downcase=="synk-lab/synk-motion")|.id' 2>/dev/null)" || convite=""
  for n in $convite; do gh api -X PATCH "user/repository_invitations/$n" >/dev/null 2>&1 && diz "Convite da Synk aceito."; done
  gh api repos/Synk-lAB/synk-motion --silent >/dev/null 2>&1 || para "A sua conta do GitHub ainda não tem acesso à Synk Motion. Mande o seu nome de usuário para a Synk e, depois do convite, rode o mesmo comando de novo."
  diz "Baixando a Synk Motion"
  alvo="$HOME/.claude/skills/synk-motion/scripts/instalar.py"; mkdir -p "$HOME/.synk-lab/instalacao/synk-motion"; baixou=nao
  for _ in 1 2 3; do
    npx --yes skills add "${SYNK_MOTION_ORIGEM:-Synk-lAB/synk-motion}" -g -a claude-code -y </dev/null >"$HOME/.synk-lab/instalacao/synk-motion/download.txt" 2>&1 && [ -f "$alvo" ] && { baixou=sim; break; }
    sleep 4
  done
  [ "$baixou" = sim ] || para "O download da Synk Motion não terminou. Confira a internet e rode o mesmo comando de novo."
  python3 "$alvo" "$@"
}
principal "$@"
