# claude-voz-mouse

Botão lateral do mouse como push-to-talk do modo de voz do Claude Code, no Windows.

Segura o botão, fala, solta. Sem tirar a mão do mouse e sem instalar o software do fabricante.

## Por que precisa de script

O voice do Claude Code no modo `hold` grava enquanto você segura Espaço. Só que o terminal não avisa quando uma tecla é solta: o Claude percebe que a tecla está segurada pela **repetição automática** dela.

Um remapeamento comum (botão → Espaço) injeta a tecla uma vez só, sem repetição, e o resultado é um espaço digitado em vez de gravação.

Este script reenvia Espaço a cada 30 ms enquanto o botão está fisicamente pressionado e para quando você solta. Para o Claude, é igual a segurar a barra de espaço.

## Requisitos

- Windows 10 ou 11
- [AutoHotkey v2](https://www.autohotkey.com/)
- Claude Code com voz ligada (`/voice`) no modo `hold`, que é o padrão
- Mouse com botões laterais que o Windows enxerga como "voltar" e "avançar"

Testado com um Logitech G502 HERO, sem G HUB instalado.

## Instalação

1. Instale o AutoHotkey v2:

   ```
   winget install AutoHotkey.AutoHotkey
   ```

2. Baixe o `voz-mouse.ahk` e dê dois cliques nele. Aparece um "H" verde na bandeja.

3. Com o cursor no prompt vazio do Claude Code, segure o botão lateral traseiro e fale.

### Subir junto com o Windows

Aperte `Win + R`, digite `shell:startup` e crie nessa pasta um atalho para o `voz-mouse.ahk`.

### Religar sozinho se o script cair

Se o "H" sumir da bandeja, o botão volta à função normal do mouse. O `manter-vivo.ahk` confere se o `voz-mouse.ahk` está rodando e sobe ele de novo quando não está. Deixe os dois arquivos na mesma pasta e agende o vigia a cada 2 minutos (ajuste os caminhos):

```
schtasks /create /tn "VozMouse-Vigia" /sc minute /mo 2 /f /tr "\"C:\caminho\AutoHotkey64.exe\" \"C:\caminho\manter-vivo.ahk\""
```

Ele não abre janela e não duplica o script quando já está tudo rodando. Para remover: `schtasks /delete /tn "VozMouse-Vigia" /f`.

## Ajustes

As três variáveis ficam no topo do script:

| Variável | Padrão | O que faz |
|---|---|---|
| `BOTAO` | `XButton1` | Botão do mouse. `XButton1` é o lateral traseiro (voltar), `XButton2` o dianteiro (avançar). |
| `INTERVALO_MS` | `30` | Intervalo entre os Espaços enviados. |
| `JANELAS` | VS Code e Windows Terminal | Janelas em que o botão vira push-to-talk. |

Depois de editar, dê dois cliques no script de novo para recarregar.

Para incluir outro terminal, acrescente o executável na lista, por exemplo `"ahk_exe wezterm-gui.exe"`.

## Comportamento

- Fora das janelas listadas, o botão continua com a função normal ("voltar" no navegador).
- Os primeiros espaços aparecem no prompt e somem sozinhos quando a gravação começa. É o aquecimento normal do voice.
- A regra vale para a janela inteira. No editor do VS Code, segurar o botão digita espaços.

## Não funcionou

- **Nada acontece:** troque `XButton1` por `XButton2`.
- **Nenhum dos dois funciona:** o botão é tratado dentro do próprio mouse (caso do botão de mira/DPI do G502) e o Windows não o enxerga. Só reprogramando pelo software do fabricante.
- **Digita espaços e não grava:** confira se o voice está ligado (`/voice`) e se o prompt está vazio.
- **Terminal aberto como administrador:** rode o script como administrador também, senão o Windows bloqueia o envio das teclas.

## Desinstalar

Clique direito no "H" da bandeja → Exit, e apague o atalho da pasta `shell:startup`.

## Licença

MIT
