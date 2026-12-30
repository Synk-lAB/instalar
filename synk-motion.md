# Synk Motion: guia de instalação

A Synk Motion faz **vídeo animado a partir do seu roteiro**, com a cor, a letra e a logo da sua marca, direto no Claude Code.

A instalação é uma mensagem só. Você cola no Claude Code, ele instala e vai falando com você em português. Leva uns 20 minutos, quase tudo é download. Quem já tem a Synk Edit termina antes, porque boa parte já está no computador.

## Antes de começar

- **O Claude Code instalado e aberto na sua conta.**
- **O convite da Synk.** Mande o seu nome de usuário do GitHub no grupo da mentoria. Quem já tem a Synk Edit usa a mesma conta. Não precisa procurar o convite no e-mail: a instalação aceita por você.
- **O computador:** Windows 10 ou 11, ou Mac com chip Apple (M1 ou mais novo) e macOS 14 ou mais novo. Mac antigo, com processador Intel: fale com a Synk antes.
- **8 GB livres** no disco e internet boa.

## Passo 1. Cole esta mensagem no Claude Code

Para copiar, passe o mouse no quadro abaixo e clique no ícone de dois quadradinhos, no canto direito. Depois abra o Claude Code em qualquer pasta, cole e aperte Enter. A mesma mensagem serve para Windows e para Mac.

```
Instala a Synk Motion neste computador para mim, do começo ao fim, me explicando em português simples.

1. Roda em segundo plano o instalador da Synk Lab.
No Windows, no PowerShell:
irm https://raw.githubusercontent.com/Synk-lAB/instalar/main/motion-windows.ps1 | iex
No Mac:
bash -c "$(curl -fsSL https://raw.githubusercontent.com/Synk-lAB/instalar/main/motion-mac.sh)"

2. Se aparecer uma janela pedindo permissão, me avisa para eu clicar em Sim, no Windows,
ou em Instalar, no Mac. Se ele precisar da senha do Mac, me pede para colar o comando do Mac
no aplicativo Terminal e espera eu avisar que terminou.

3. Se ele pedir para entrar no GitHub, me mostra o código e o link e espera eu entrar.

4. Quando ele parar na licença, lê o arquivo INSTALAR.md que ficou em ~/.claude/skills/synk-motion,
me mostra o resumo da licença, pergunta se eu aceito e o meu nome completo,
e continua até aparecer TUDO PRONTO.
```

## Passo 2. Responda o que ele perguntar

| O que aparece | O que você faz |
| :-- | :-- |
| O Claude pede permissão para rodar alguma coisa | Pode permitir |
| Uma janela do Windows: "Deseja permitir que este aplicativo faça alterações?" | Clique em **Sim** |
| Uma janela da Apple, para instalar ferramentas | Clique em **Instalar** |
| Um código e um link do GitHub | Abra o link, entre na sua conta, cole o código e autorize. Quem já instalou a Synk Edit não passa por isto |
| O resumo da licença | Leia. Se concordar, diga que aceita e escreva o seu nome completo |

No Mac, se ele pedir para você usar o Terminal: aperte Command e a barra de espaço, escreva Terminal e aperte Enter. Cole o comando e digite a senha do computador. Ela não aparece enquanto você digita. É normal.

## Passo 3. Feche e abra o Claude Code

Quando aparecer **TUDO PRONTO**, feche o Claude Code e abra de novo. Sem isso, a Synk Motion não aparece nas conversas.

## Passo 4. Faça o primeiro vídeo

Abra o Claude Code **na pasta do projeto do cliente**, para ele achar a cor, a letra e a logo, e peça:

```
faz um Reels animado de 30 segundos sobre a promoção de sexta
```

1. Ele escreve o roteiro inteiro e mostra. Você corrige ou diz "ok".
2. O vídeo abre tocando no navegador, ainda sem voz. Não gostou de uma cena? Clique em **Trocar** e escolha outra.
3. Ele entrega o texto da locução. Você gera a voz no ElevenLabs, com a sua conta, e salva o áudio em Downloads.
4. Os efeitos sonoros entram no tempo do movimento. Ouça os dois jeitos, Discreto e Marcado, e fique com um.
5. Gostou? Diga **pode exportar**. O vídeo vai para a pasta **Synk Motion**, dentro da sua pasta pessoal, e a janela abre com ele selecionado.

Assista com som antes de postar: o programa mede os sons, mas não ouve.

## Se alguma coisa parar

| O que aconteceu | O que fazer |
| :-- | :-- |
| Parou no meio, caiu a internet ou o computador desligou | Cole a mesma mensagem de novo. Ele continua do que falta |
| "A sua conta do GitHub ainda não tem acesso à Synk Motion" | Mande o seu nome de usuário do GitHub no grupo e, depois do convite, cole a mensagem de novo |
| "Quase. Ainda falta..." | Diga ao Claude: **continua a instalação da Synk Motion** |
| Fechou e abriu, e a Synk Motion não aparece | Diga ao Claude: **confere a instalação da Synk Motion** |
| Instalou na internet da empresa e o download não termina | Tente em outra rede, como a de casa ou a do celular |
| Continua parando no mesmo lugar | Mande um print da tela no grupo |

## Prefere instalar sem o Claude?

Dá para colar só o comando, e ele pergunta tudo ali mesmo.

**Windows:** aperte a tecla do Windows, escreva PowerShell e aperte Enter. Cole e aperte Enter:

```
irm https://raw.githubusercontent.com/Synk-lAB/instalar/main/motion-windows.ps1 | iex
```

**Mac:** aperte Command e a barra de espaço, escreva Terminal e aperte Enter. Cole e aperte Enter:

```
bash -c "$(curl -fsSL https://raw.githubusercontent.com/Synk-lAB/instalar/main/motion-mac.sh)"
```

## Como atualizar

Quando a Synk avisar que saiu versão nova, cole no Claude Code:

```
Atualiza a minha Synk Motion, rodando este comando: npx --yes skills update synk-motion -g -y
Depois roda o scripts/instalar.py dela.
```

Os seus vídeos, os seus favoritos e a sua licença ficam como estão.
