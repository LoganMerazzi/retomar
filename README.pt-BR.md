# retomar

[English](README.md) · **Português**

Reabre sua sessão do [Omarchy](https://omarchy.org/) / Hyprland depois de um
reboot: janelas nos seus workspaces, abas do Chrome e sessões do Claude Code
(no [Herdr](https://herdr.dev/) ou em qualquer terminal).


## Instalação

```
git clone https://github.com/LoganMerazzi/retomar ~/Projects/retomar
~/Projects/retomar/install.sh
```

O `install.sh` cria um link de `retomar` em `~/.local/bin` e ativa duas
unidades do systemd de usuário: um timer que tira um snapshot a cada 2 minutos
e um serviço que restaura a última sessão no login. Para desfazer:
`./install.sh --uninstall`. Só precisa de Python 3.

## Uso

```
retomar save                # tira um snapshot agora
retomar show                # resume o último snapshot (ou um arquivo dado)
retomar restore --dry-run   # mostra o que uma restauração abriria
retomar restore --force     # restaura agora (reaproveita janelas já abertas)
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

Janelas que o Omarchy marca como `game` são registradas mas não reabertas; o
launcher delas (Steam, Heroic, Lutris) sim, mesmo que estivesse só na bandeja.
Os snapshots ficam só na sua máquina, mas contêm a URL de todas as abas
abertas. Nenhum snapshot é tirado enquanto o menu de energia do Omarchy fecha
as janelas, então um reboot nunca grava uma sessão pela metade.

## Restauração

No login, `retomar restore --login` pega o snapshot mais recente de *antes*
deste boot e, para cada janela:

- reaproveita uma janela da mesma classe que já esteja aberta (o Spotify do
  autostart, por exemplo), senão abre pelo Hyprland no workspace dela;
- coloca no workspace certo, as flutuantes na mesma posição e tamanho;
- janelas do Chrome reabrem com todas as abas (`--new-window url…`), web apps
  com `omarchy-launch-webapp`;
- sessões do Claude Code são retomadas com `claude --resume <id>`. O Herdr já
  traz cada terminal de volta como shell no mesmo endereço depois do reboot,
  então o retomar digita o comando lá; o Omarchy agent reabre com
  `omarchy-agent --session <id>`; outras janelas de terminal rodam na pasta delas.

Roda uma vez por boot e mostra uma notificação no início e no fim.
Logs: `journalctl --user -u retomar-restore`.

Limites conhecidos: a ordem dos tiles dentro de um workspace pode mudar, abas
fixadas voltam soltas, e o Chrome abre na primeira aba em vez da que estava ativa.

## Configuração

Opcional: copie [`config.example.toml`](config.example.toml) para
`~/.config/retomar/config.toml`. Dá para desligar a restauração no login,
ignorar classes, manter jogos, parar de retomar o Claude ou adicionar
launchers de bandeja.

## Licença

MIT
