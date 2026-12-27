# Painel do Carro (GTA VI)

**[Baixar a última versão](https://github.com/Valenza-dev/painel-do-carro-gta6/releases/latest)** · [English](#english)

![Painel do Carro](imagens/1-capa.jpg)

Painel de instrumentos para os carros do GTA VI. Cada tipo de veículo tem o seu, que aparece sozinho quando você entra. Mod grátis de **Valenza.dev**. Esta é a primeira versão, ainda em teste.

## O que ele faz

- Quatro painéis: esportivo (também nas motos), sedã, utilitário e clássico
- Velocidade, giro, combustível e saúde do motor lidos do jogo
- Cinto de segurança, manual ou automático: a batida machuca menos
- Setas e pisca-alerta que acendem no carro, farol baixo e alto
- Tranca a distância (até 25 m), com alarme se alguém forçar a porta
- km/h ou mph, posição e tamanho ajustáveis
- Mostra a música do Tocaí, se você tiver o mod instalado (opcional)

![Os quatro painéis](imagens/3-quatro-paineis.jpg)

## Requisitos

- PC com GTA VI 1.0.2.1 rodando pelo VODKA ou pelo Tequila (versões não oficiais). Não funciona em PS5 nem Xbox.
- [VISE 0.9.1](https://github.com/letilav0/VISE/releases) (no Tequila, testado com o VISE 1.1.0)

## Instalação

1. Feche o jogo.
2. Baixe o `.zip` em [Releases](https://github.com/Valenza-dev/painel-do-carro-gta6/releases/latest) e extraia em qualquer pasta.
3. Abra **Instalar Painel do Carro.bat**. Se ele pedir, escolha a pasta do VODKA ou do Tequila.
4. Abra o jogo e entre em um carro.

**Manual:** copie `painel_carro.luau` e a pasta `painel_carro` (estão em `arquivos`) para a pasta `scripts` do VODKA ou do Tequila.

**Remover:** abra **Desinstalar Painel do Carro.bat**.

## Teclas

| Tecla | Função |
| --- | --- |
| `,` e `.` | Seta esquerda e direita (as do controle também aparecem no painel) |
| `M` | Pisca-alerta |
| `B` | Cinto |
| `T` | Farol baixo, alto, desligado |
| `Z` | Neblina (só a luz do painel) |
| `-` | Trancar e destrancar |
| `P` | Ajuste: as setas movem, `,` e `.` mudam o tamanho, `T` troca km/h e mph, `P` salva |

Para trocar as teclas, edite a tabela `KEYS` no começo do `painel_carro.luau`.

## Bom saber

- Com o cinto preso, F não abre a porta. Solte com `B` primeiro. No modo automático (`P` e depois `B`), ele prende ao entrar e solta sozinho ao sair, também pelo controle.
- Tranca automática (`P` e depois `-`): tranca quando você se afasta 10 m e destranca quando volta. Vem desligada.
- A marcha é estimada pelo giro. Temperatura e ABS são simulados.
- O painel mostra o farol real do carro, também quando o jogo o acende sozinho.
- O painel some nas cutscenes e com o celular aberto, e esmaece quando chega uma notificação. Esmaecer precisa do VISE 0.9.10 ou mais novo.

## Deu problema?

Abra uma [issue](https://github.com/Valenza-dev/painel-do-carro-gta6/issues) e diga o que aconteceu, em qual carro, e cole as linhas com `[painel]` do arquivo `vise.log`, na pasta do VODKA ou do Tequila.

---

## English

**[Download the latest version](https://github.com/Valenza-dev/painel-do-carro-gta6/releases/latest)**

Instrument panel for GTA VI cars. Each type of vehicle has its own dashboard, which shows up by itself when you get in. First version, still in testing. The messages shown in the game are in Portuguese.

**Features:** four dashboards (sports and motorbikes, sedan, utility, classic), speed, RPM, fuel and engine health from the game, seat belt, turn signals, hazard lights, low and high beam, remote lock with alarm, km/h or mph.

**Requirements:** PC with GTA VI 1.0.2.1 through VODKA or Tequila (unofficial versions) and [VISE 0.9.1](https://github.com/letilav0/VISE/releases) (on Tequila, tested with VISE 1.1.0). Not for PS5 or Xbox.

**Install:** close the game, extract the `.zip`, run **Instalar Painel do Carro.bat**, then get in a car. To do it by hand, copy `painel_carro.luau` and the `painel_carro` folder (inside `arquivos`) to the `scripts` folder of VODKA or Tequila.

**Keys:** `,` and `.` turn signals (the controller's also show on the dash) · `M` hazard lights · `B` seat belt · `T` headlights · `Z` fog (dash light only) · `-` lock · `P` adjust (arrows move, `,` and `.` resize, `T` km/h or mph, `P` saves)

**Good to know:** unbuckle with `B` before leaving the car. With the automatic belt (`P` then `B`) it buckles when you get in and never blocks the exit, on the controller too. Automatic lock (`P` then `-`, off by default) locks the car 10 m away and unlocks it when you come back. The gear is estimated; temperature and ABS are simulated. The dashboard hides during cutscenes and while the phone is open, and fades when a notification arrives. Fading needs VISE 0.9.10 or newer.

---

## Créditos e licença

- Painel do Carro: Valenza.dev, licença [MIT](LICENSE)
- [VISE](https://github.com/letilav0/VISE), de letilav0 (MIT)

As imagens são montagens com o painel do mod sobre cenas do jogo. Mod feito por fã, sem ligação com a Rockstar Games.
