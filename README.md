[README.md](https://github.com/user-attachments/files/36083458/README.md)
::: {align="center"}
# Windows Setup

**Guia de instalação e restauração do ambiente Windows**

Komorebi · YASB · Tacky-Borders · Taskbar Hide · Nilesoft Shell
:::

------------------------------------------------------------------------

## Sobre este repositório

Este repositório reúne os arquivos de configuração e as instruções
necessárias para reconstruir meu ambiente Windows após uma formatação.

A ideia é simples: instalar os programas, restaurar as configurações
salvas aqui e recuperar o ambiente de trabalho sem precisar configurar
tudo manualmente outra vez.

## Índice

-   [1. Pré-requisitos](#1-pré-requisitos)
-   [2. Komorebi](#2-komorebi)
    -   [Opção A --- Versão original](#opção-a--versão-original)
    -   [Opção B --- Fork Cipheroute](#opção-b--fork-cipheroute)
    -   [Configurar a variável de
        ambiente](#configurar-a-variável-de-ambiente)
-   [3. YASB DEV 3.0.0](#3-yasb-dev-300)
-   [4. Tacky-Borders](#4-tacky-borders)
-   [5. Taskbar Hide](#5-taskbar-hide)
-   [6. Nilesoft Shell](#6-nilesoft-shell)
-   [7. Restaurar as configurações](#7-restaurar-as-configurações)
-   [8. Checklist pós-instalação](#8-checklist-pós-instalação)

------------------------------------------------------------------------

## 1. Pré-requisitos

Antes de começar, tenha em mãos:

  ---------------------------------------------------------------------------------------------------------------------
  Requisito               Finalidade              Download
  ----------------------- ----------------------- ---------------------------------------------------------------------
  Windows 10/11           Sistema operacional     ---

  Git for Windows         Clonar a fork do        [git-scm.com](https://git-scm.com/downloads)
                          Komorebi e este         
                          repositório             

  WinGet                  Instalar programas pelo [App Installer](https://aka.ms/getwinget)
                          terminal                

  Rust                    Compilar a fork do      [rustup.rs](https://rustup.rs/)
                          Komorebi                

  Visual Studio Build     Compilador C++          [Visual
  Tools                   necessário para a       Studio](https://visualstudio.microsoft.com/visual-cpp-build-tools/)
                          compilação              
  ---------------------------------------------------------------------------------------------------------------------

> **Observação:** Rust e Visual Studio Build Tools são necessários
> somente para a instalação da fork Cipheroute por compilação. Para a
> versão original do Komorebi, não é necessário instalá-los manualmente.

Abra o PowerShell e verifique as ferramentas:

``` powershell
git --version
winget --version
```

Se algum comando não for reconhecido, conclua a instalação
correspondente e abra um novo terminal.

------------------------------------------------------------------------

## 2. Komorebi

O [Komorebi](https://github.com/LGUG2Z/komorebi) é um gerenciador de
janelas tiling para Windows.

Este guia oferece duas opções de instalação. **Escolha apenas uma
delas.**

### Opção A --- Versão original

Repositório: [LGUG2Z/komorebi](https://github.com/LGUG2Z/komorebi)

No PowerShell:

``` powershell
winget install --id LGUG2Z.komorebi
```

Feche e abra novamente o terminal. Em seguida, verifique:

``` powershell
komorebic --version
```

### Opção B --- Fork Cipheroute

Fork: [cipheroute/komorebi --- branch
`first-simple`](https://github.com/cipheroute/komorebi/tree/first-simple)

Esta opção instala uma versão alternativa mantida nessa branch e exige
compilação a partir do código-fonte.

#### 1. Instalar os pré-requisitos de compilação

Instale:

-   [Rust](https://rustup.rs/)
-   [Visual Studio Build
    Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/)

No instalador do Visual Studio Build Tools, selecione **Desktop
development with C++** e inclua as ferramentas MSVC e o Windows SDK.

#### 2. Clonar a branch

``` powershell
cd $env:USERPROFILE

git clone --branch first-simple --single-branch https://github.com/cipheroute/komorebi.git

cd "$env:USERPROFILE\komorebi"
```

#### 3. Compilar e instalar

Os comandos abaixo correspondem à estrutura de workspace esperada pelo
Komorebi original. Antes de executá-los, confira o README e a estrutura
atual da branch `first-simple`, pois a fork pode ter alterado os
componentes disponíveis.

``` powershell
cargo +stable install --path komorebi --locked
cargo +stable install --path komorebic --locked
cargo +stable install --path komorebic-no-console --locked
cargo +stable install --path komorebi-gui --locked
cargo +stable install --path komorebi-bar --locked
cargo +stable install --path komorebi-shortcuts --locked
```

Verifique a instalação:

``` powershell
komorebic --version
```

> **Importante:** não instale a versão original e a fork como se fossem
> duas instalações independentes. Escolha a versão que deseja utilizar e
> evite conflitos entre executáveis.

### Configurar a variável de ambiente

Depois de instalar qualquer uma das versões, configure
`KOMOREBI_CONFIG_HOME`. Essa variável informa ao Komorebi onde encontrar
seus arquivos de configuração.

O destino deve ser:

``` text
%USERPROFILE%\.config\komorebi
```

Configure a variável no escopo do usuário pelo PowerShell:

``` powershell
[Environment]::SetEnvironmentVariable(
    "KOMOREBI_CONFIG_HOME",
    "$env:USERPROFILE\.config\komorebi",
    "User"
)
```

Feche e abra novamente os terminais para atualizar o ambiente.

Confira o valor salvo:

``` powershell
[Environment]::GetEnvironmentVariable("KOMOREBI_CONFIG_HOME", "User")
```

O resultado deve apontar para a pasta `.config\komorebi` do usuário
atual.

------------------------------------------------------------------------

## 3. YASB DEV 3.0.0

O [YASB](https://github.com/amnweb/yasb) é uma barra de status
personalizável para Windows.

**Versão utilizada neste ambiente: DEV 3.0.0.**

-   [Releases do YASB](https://github.com/amnweb/yasb/releases)
-   [Repositório oficial](https://github.com/amnweb/yasb)

### Instalação

1.  Abra a [página de
    Releases](https://github.com/amnweb/yasb/releases).
2.  Localize a release **DEV 3.0.0**.
3.  Expanda a seção **Assets**.
4.  Baixe o instalador MSI adequado à arquitetura do computador.
5.  Execute o instalador e siga as instruções.

> **Atenção:** utilize especificamente a release DEV 3.0.0. Não
> substitua por uma versão estável diferente. Os nomes dos instaladores
> podem variar entre releases; confira os arquivos disponíveis em
> Assets.

------------------------------------------------------------------------

## 4. Tacky-Borders

O [Tacky-Borders](https://github.com/luke-you/tacky-borders) adiciona
bordas personalizáveis às janelas abertas no Windows.

-   [Repositório oficial](https://github.com/luke-you/tacky-borders)
-   [Releases](https://github.com/luke-you/tacky-borders/releases)

### Instalação

1.  Acesse a página de Releases.
2.  Baixe o pacote ou executável disponibilizado para Windows.
3.  Extraia o conteúdo, se necessário.
4.  Mantenha o executável em uma pasta permanente.
5.  Execute o programa.

A pasta de configuração utilizada neste ambiente é:

``` text
%USERPROFILE%\.config\tacky-borders\
```

O arquivo de configuração principal é:

``` text
config.yaml
```

------------------------------------------------------------------------

## 5. Taskbar Hide

O [Taskbar Hide](https://github.com/amnweb/thide) permite ocultar e
exibir a barra de tarefas do Windows por meio de comandos.

-   [Repositório oficial](https://github.com/amnweb/thide)
-   [Releases](https://github.com/amnweb/thide/releases)

### Instalação

1.  Acesse a página de Releases.
2.  Baixe o instalador MSI correspondente à arquitetura do computador.
3.  Execute o instalador e conclua a instalação.

Quando disponível, o instalador adiciona o executável ao `PATH` do
Windows.

### Verificar instalação

``` powershell
thide help
```

### Comandos úteis

  Ação                              Comando
  --------------------------------- --------------------------
  Ocultar a barra de tarefas        `thide hide`
  Exibir a barra de tarefas         `thide show`
  Alternar visibilidade             `thide toggle`
  Ativar inicialização automática   `thide enable-autostart`

------------------------------------------------------------------------

## 6. Nilesoft Shell

O [Nilesoft Shell](https://nilesoft.org/) personaliza o menu de contexto
do Windows, permitindo adicionar, modificar e remover opções.

-   [Site oficial](https://nilesoft.org/)
-   [Documentação de
    instalação](https://www.nilesoft.org/docs/installation)

### Instalação

No PowerShell:

``` powershell
winget install Nilesoft.Shell
```

A instalação padrão utiliza:

``` text
C:\Program Files\Nilesoft Shell\
```

A instalação pode solicitar permissões de administrador. Quando
solicitado, permita a reinicialização do Windows Explorer.

### Restaurar a configuração

O arquivo principal é:

``` text
shell.nss
```

Na instalação padrão, ele fica em:

``` text
C:\Program Files\Nilesoft Shell\shell.nss
```

Os arquivos deste repositório devem ser copiados para a pasta padrão do
Nilesoft Shell, preservando também as pastas e os arquivos auxiliares
referenciados pelo `shell.nss`.

> **Atenção:** `Program Files` exige permissões de administrador para
> alterações. Faça backup dos arquivos originais antes de substituí-los.
> Depois de restaurar os arquivos, recarregue o Shell conforme as
> instruções da documentação da versão instalada.

------------------------------------------------------------------------

## 7. Restaurar as configurações

Depois de instalar os programas, clone este repositório, caso ainda não
tenha feito isso:

``` powershell
cd $env:USERPROFILE

git clone https://github.com/SEU_USUARIO/windows-setup.git

cd "$env:USERPROFILE\windows-setup"
```

Substitua `SEU_USUARIO` pelo nome da sua conta no GitHub.

### Pastas de destino

  Programa         Pasta de destino
  ---------------- ---------------------------------------------------
  Komorebi         `%USERPROFILE%\.config\komorebi\`
  YASB             `%USERPROFILE%\.config\yasb\`
  Tacky-Borders    `%USERPROFILE%\.config\tacky-borders\`
  Nilesoft Shell   `C:\Program Files\Nilesoft Shell\`
  Taskbar Hide     Não requer restauração de configuração neste guia

### Restaurar as pastas `.config`

Abra o PowerShell na raiz do repositório e execute:

``` powershell
$config = "$env:USERPROFILE\.config"

New-Item -ItemType Directory -Force -Path $config | Out-Null

Copy-Item ".\komorebi\*" "$config\komorebi\" -Recurse -Force

Copy-Item ".\yasb\*" "$config\yasb\" -Recurse -Force

Copy-Item ".\tacky-borders\*" "$config\tacky-borders\" -Recurse -Force
```

> Os comandos pressupõem que as pastas do repositório contenham os
> arquivos de configuração correspondentes. Se algum programa ainda não
> tiver uma pasta no repositório, remova a linha correspondente até
> adicioná-la.

### Restaurar o Nilesoft Shell

Copie o conteúdo da pasta:

``` text
nilesoft-shell/
```

Para:

``` text
C:\Program Files\Nilesoft Shell\
```

Faça isso com permissões de administrador e preserve a estrutura de
diretórios. Não substitua arquivos sem antes verificar se há
configurações originais que precisam ser mantidas.

------------------------------------------------------------------------

## 8. Checklist pós-instalação

Use esta lista para conferir se o ambiente foi restaurado corretamente.

### Instalação

-   [ ] Git instalado.
-   [ ] WinGet funcionando.
-   [ ] Komorebi instalado (original ou fork).
-   [ ] YASB DEV 3.0.0 instalado.
-   [ ] Tacky-Borders instalado.
-   [ ] Taskbar Hide instalado.
-   [ ] Nilesoft Shell instalado.

### Configurações

-   [ ] `KOMOREBI_CONFIG_HOME` configurada.
-   [ ] Arquivos do Komorebi restaurados.
-   [ ] Arquivos do YASB restaurados.
-   [ ] Arquivos do Tacky-Borders restaurados.
-   [ ] Arquivos do Nilesoft Shell restaurados.
-   [ ] Inicialização automática configurada quando necessário.

### Testes finais

-   [ ] Komorebi inicia e reconhece a configuração.
-   [ ] Workspaces e atalhos funcionando.
-   [ ] YASB inicia e carrega o tema.
-   [ ] Tacky-Borders aplica as bordas corretamente.
-   [ ] Taskbar Hide responde aos comandos.
-   [ ] Nilesoft Shell carrega o menu de contexto personalizado.
-   [ ] Windows Explorer reiniciado, se necessário.

------------------------------------------------------------------------

::: {align="center"}
**Windows Setup**\
*Um ambiente organizado, documentado e fácil de restaurar.*
:::
