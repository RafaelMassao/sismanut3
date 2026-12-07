# Sismanut3 — catálogo e checklists do setor CNC

## Critério de inclusão

A planilha `VerificaçãodasmáquinasCNC.xlsx` contém 13 guias. Foram incluídas as 11 guias com itens de verificação preenchidos. `P 80` e `DK-80` não têm roteiro utilizável e ficam fora do catálogo até receberem formulários completos.

As perguntas foram transcritas, tiveram acentuação/pontuação e numeração padronizadas e mantêm os parâmetros registrados na planilha. D800_1/D800_2 compartilham um roteiro; FORM E 350 1/2 também. Isso resulta em 9 modelos de checklist e 99 perguntas únicas aplicadas a 11 máquinas físicas (125 perguntas ao somar os formulários de cada unidade).

## Padrão de identificação

O código segue o padrão existente de prefixo de família + hífen + número de dois dígitos. O nome/modelo fica na descrição da máquina:

- `CT` — Centro de Usinagem CNC
- `TC` — Torno CNC
- `EE` — Eletroerosão

| Código | Nome no cadastro | Guia da planilha | Itens |
|---|---|---|---:|
| CT-01 | Centro de Usinagem Discovery 760 | Discovery 760 | 19 |
| CT-02 | Centro de Usinagem D800 01 | D800_1 | 19 |
| CT-03 | Centro de Usinagem D800 02 | D800_2 | 19 |
| CT-04 | Centro de Usinagem Veker 1066 | Veker 1066 | 18 |
| CT-05 | Centro de Usinagem MILL E 500 U | MILL E 500 U | 10 |
| CT-06 | Centro de Usinagem α-C400iC | α-C400ic | 2 |
| TC-01 | Torno CNC Centur 30D | Centur 30D | 12 |
| TC-02 | Torno CNC GL250 M | GL250 M | 10 |
| EE-01 | Eletroerosão FORM E 350 01 | FORM E 350 1 | 7 |
| EE-02 | Eletroerosão FORM E 350 02 | FORM E 350 2 | 7 |
| EE-03 | Eletroerosão EDM 500 NC | EDM 500 NC | 2 |

## Perguntas por modelo

As respostas seguem os textos do formulário-fonte: **Realizado / Não realizado** para itens de rotina e **Conforme / Não conforme** para itens de segurança. “Não realizado” gera **Liberada com Pendência**; qualquer “Não conforme” de segurança gera **Não Liberada**; tudo conforme gera **Liberada**. Essa regra mantém a semântica operacional já usada no sistema. Recomenda-se validar com o responsável técnico se os testes de transportador/esteira devem ser pendência ou bloqueio antes do uso em produção.

### Discovery 760 — 19 itens

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário).
2. Verificar o nível de óleo lubrificante (VG 68) e completar se necessário.
3. Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%).
4. Verificar o condensador da unidade de conservação (drenar se necessário).
5. Verificar o nível do óleo lubrificante da caixa de separação (descartar se necessário).
6. Limpar o cone do fuso (eixo-árvore).
7. Realizar teste de funcionamento do transportador de cavaco.

**Segurança — Conforme / Não conforme**

1. Verificar o nível de óleo pneumático (VG 10).
2. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
3. Verificar se a pressão pneumática geral está entre 4 e 6 bar.
4. Verificar se a pressão pneumática do fuso está entre 0,5 e 1 bar.
5. Acionar a chave geral e verificar o funcionamento da máquina.
6. Verificar o funcionamento dos botões de emergência.
7. Verificar o funcionamento do sensor da porta dianteira.
8. Verificar o funcionamento do sensor da porta direita.
9. Verificar o funcionamento do sensor da porta esquerda.
10. Verificar o funcionamento da chave de liberação de serviço com a porta aberta.
11. Verificar o funcionamento do botão de soltar a ferramenta.
12. Executar o programa de pré-aquecimento.

### D800 — 19 itens por máquina (D800_1 e D800_2)

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário).
2. Verificar o nível de óleo lubrificante (VG 68) e completar se necessário.
3. Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%).
4. Verificar o condensador da unidade de conservação geral (drenar se necessário).
5. Verificar o nível do óleo lubrificante da caixa de separação (descartar se necessário).
6. Verificar o condensador da unidade de conservação do cabeçote (drenar se necessário).
7. Verificar o condensador da unidade de conservação da régua óptica (drenar se necessário).
8. Limpar o cone do fuso (eixo-árvore).

**Segurança — Conforme / Não conforme**

1. Verificar o nível de óleo pneumático (VG 32).
2. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
3. Verificar se a pressão pneumática geral está em 5 bar.
4. Acionar a chave geral e verificar o funcionamento da máquina.
5. Verificar o funcionamento dos botões de emergência.
6. Verificar o funcionamento do sensor da porta dianteira.
7. Verificar o funcionamento da chave de liberação de serviço com a porta aberta.
8. Verificar se a pressão pneumática do cabeçote está em 1 bar.
9. Verificar se a pressão pneumática da régua óptica está em 1 bar.
10. Verificar o funcionamento do botão de soltar a ferramenta.
11. Executar o programa de pré-aquecimento.

### Veker 1066 — 18 itens

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário).
2. Verificar o nível de óleo lubrificante (VG 68) e completar se necessário.
3. Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%).
4. Verificar o condensador da unidade de conservação (drenar se necessário).
5. Verificar o nível do óleo lubrificante da caixa de separação (descartar se necessário).
6. Limpar o cone do fuso (eixo-árvore).
7. Realizar teste de funcionamento do transportador de cavaco.

**Segurança — Conforme / Não conforme**

1. Verificar o nível de óleo pneumático (VG 22).
2. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
3. Verificar se a pressão pneumática geral está em 6 bar.
4. Acionar a chave geral e verificar o funcionamento da máquina.
5. Verificar o funcionamento dos botões de emergência.
6. Verificar o funcionamento do sensor da porta dianteira.
7. Verificar se a porta direita está trancada.
8. Verificar se a porta esquerda está trancada.
9. Verificar o funcionamento do botão de liberação de serviço com a porta aberta.
10. Verificar o funcionamento do botão de soltar a ferramenta.
11. Executar o programa de pré-aquecimento.

### Centur 30D — 12 itens

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário).
2. Verificar o nível de óleo lubrificante (VG 68) e completar se necessário.
3. Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%).
4. Verificar a limpeza da bandeja de cavaco.

**Segurança — Conforme / Não conforme**

1. Verificar o nível de óleo hidráulico (VG 32).
2. Acionar a chave geral e verificar o funcionamento da máquina.
3. Verificar o funcionamento do botão de emergência.
4. Verificar se a porta traseira está trancada.
5. Verificar o funcionamento do sensor da porta direita.
6. Verificar o funcionamento do sensor da porta esquerda.
7. Verificar o funcionamento da chave de liberação de serviço com a porta aberta.
8. Executar o programa de pré-aquecimento.

### GL250 M — 10 itens

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário).
2. Verificar o nível de óleo lubrificante (VG 68) e completar se necessário.
3. Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%).
4. Verificar o funcionamento da esteira.

**Segurança — Conforme / Não conforme**

1. Verificar o nível de óleo hidráulico (VG 32).
2. Acionar a chave geral e verificar o funcionamento da máquina.
3. Verificar o funcionamento do botão de emergência.
4. Verificar o funcionamento do sensor da porta dianteira.
5. Verificar o funcionamento da chave de liberação de serviço com a porta aberta.
6. Executar o programa de pré-aquecimento.

### MILL E 500 U — 10 itens

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza do filtro de ar da geladeira (e limpar se necessário).
2. Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%).
3. Verificar a quantidade de manta do óleo solúvel (descartar se necessário).
4. Realizar teste de funcionamento do transportador de cavaco.

**Segurança — Conforme / Não conforme**

1. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
2. Acionar a chave geral e verificar o funcionamento da máquina.
3. Verificar o funcionamento do sensor da porta dianteira.
4. Verificar o funcionamento do botão de liberação de serviço com a porta aberta.
5. Verificar o funcionamento do botão de soltar a ferramenta.
6. Executar o programa de pré-aquecimento.

### FORM E 350 — 7 itens por máquina (unidades 01 e 02)

**Rotina — Realizado / Não realizado**

1. Verificar a limpeza dos dois filtros de ar da geladeira (e limpar se necessário).
2. Verificar o fluido da geladeira (completar se necessário com água desmineralizada).
3. Verificar o nível de óleo lubrificante (VG 68); bombear duas a três vezes ao ligar a máquina.
4. Verificar o nível de óleo dielétrico (completar se necessário).

**Segurança — Conforme / Não conforme**

1. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
2. Acionar a chave geral e verificar o funcionamento da máquina.
3. Verificar o funcionamento do sensor da porta dianteira.

### EDM 500 NC — 2 itens

**Segurança — Conforme / Não conforme**

1. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
2. Acionar a chave geral e verificar o funcionamento da máquina.

### α-C400iC — 2 itens

**Segurança — Conforme / Não conforme**

1. Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite.
2. Acionar a chave geral e verificar o funcionamento da máquina.

## O que muda nas telas e no banco

- A seleção de máquina passa a usar o código e a descrição/modelo; cada unidade carrega o checklist associado à sua `checklist_key`.
- A tela de manutenção renderiza os grupos **Rotina** e **Segurança** (os nomes antigos continuam para registros legados), exige todas as respostas e calcula o status conforme acima.
- Corretivas, TV, painel docente e gestão mostram apenas máquinas ativas do novo setor.
- Os equipamentos anteriores ficam com `ativo = false`; não são apagados, portanto os registros, alertas e chaves estrangeiras permanecem para consulta.
- A planilha tinha erros de numeração em algumas guias; a numeração mostrada no app é sequencial e o conteúdo técnico foi mantido.

## Aplicação

Para base existente, execute `sql-setup/00009_catalogo_setor_cnc.sql` somente no projeto Supabase separado do Sismanut3. No banco novo Sismanut3 (ref `yhawowvsvckemzfevfce`), foram aplicadas as migrations `00001`, `00003`, `00005`, `00006`, `00007` e `00008`. Foi criado somente o admin padrão novo; nenhum usuário, perfil, histórico ou chamado do Sismanut1 foi copiado. Confira também que o deploy do Sismanut3 usa as credenciais desse backend separado antes de publicar o código.
