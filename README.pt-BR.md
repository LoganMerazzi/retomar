# retomar

[English](README.md) · **Português**

Reabre sua sessão do [Omarchy](https://omarchy.org/) / Hyprland depois de um
reboot: janelas nos seus workspaces, abas do Chrome e sessões do Claude Code
(no [Herdr](https://herdr.dev/) ou em qualquer terminal).

> Status: **salvar funciona**; restaurar é o próximo passo.

## Instalação

```
git clone https://github.com/LoganMerazzi/retomar ~/Projects/retomar
~/Projects/retomar/install.sh
```

O `install.sh` cria um link de `retomar` em `~/.local/bin` e ativa um timer do
systemd de usuário que tira um snapshot a cada 2 minutos. Para desfazer:
`./install.sh --uninstall`. Só precisa de Python 3.

## Uso

```
retomar save   # tira um snapshot agora
retomar show   # resume o último snapshot (ou um arquivo dado)
```

Os snapshots ficam em `~/.local/state/retomar/`: `latest.json` é reescrito a
cada execução, e uma cópia vai para `snapshots/` só quando algo relevante muda
(ficam os últimos 50). Cada um guarda o boot id, para a restauração pegar o
último estado de *antes* do boot atual.

## O que é salvo

| Origem | O quê |
|---|---|
| Hyprland | cada janela: classe, workspace (inclusive especiais), monitor, flutuante, posição/tamanho, comando, pasta, arquivo `.desktop` |
| Chrome | cada janela com suas abas (URL, título, fixada, ativa), lidas do arquivo `Sessions/Session_*` do perfil; web apps do Omarchy pela URL |
| Herdr | endereço e pasta de cada terminal e a sessão do Claude Code rodando nele |
| Claude Code | id, nome e flags de cada `claude` rodando num terminal do Herdr ou numa janela de terminal, via `~/.claude/sessions/<pid>.json` |

Os snapshots ficam só na sua máquina, mas contêm a URL de todas as abas abertas.

## Licença

MIT
