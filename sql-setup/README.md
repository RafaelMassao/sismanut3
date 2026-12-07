# Banco de dados Supabase do Sismanut3

O Sismanut3 usa um projeto Supabase exclusivo. Nunca execute estes scripts no Sismanut1. Antes de aplicar SQL, confirme o nome e o identificador do projeto aberto no Supabase.

## Instalação em banco novo e vazio

Execute no projeto Sismanut3, nesta ordem:

1. `00001_init.sql` — cria tabelas, funções, RLS, políticas base, o catálogo ativo CNC e um novo perfil administrativo inicial.
2. `00003_allow_update_manutencao.sql` — permite corrigir as próprias manutenções.
3. `00005_enable_realtime.sql` — habilita Realtime para o painel.
4. `00006_add_tv_role.sql` — adiciona o perfil de TV.
5. `00007_tv_read_access.sql` — inclui o perfil TV nas leituras autorizadas.
6. `00008_tv_public_kiosk.sql` — permite o quiosque público `/tv`, com acesso anônimo limitado às colunas de exibição necessárias.

Não execute `00004_seed_test_data.sql` em produção: ele cria usuários e registros fictícios. `00002_fix_admin_email.sql` é uma correção para instalações antigas e não é necessário no banco novo.

O `00001_init.sql` cria uma conta administrativa **nova** (`admin` / `1073357`); não copia contas nem dados do Sismanut1. Altere a senha antes de colocar o sistema em produção. Nenhum perfil, usuário Auth, histórico ou chamado antigo foi importado sem uma lista específica autorizada.

## Banco Sismanut3 já existente

`00009_catalogo_setor_cnc.sql` destina-se somente a uma base Sismanut3 que já possua o schema antigo. Ele marca o catálogo antigo como inativo e mantém máquinas e históricos existentes. Não o use no Sismanut1. No projeto Sismanut3 recém-criado e vazio, use a instalação da seção anterior em vez da migração `00009`.

## Conexão da aplicação

O cliente frontend usa `VITE_SUPABASE_URL`, `VITE_SUPABASE_PUBLISHABLE_KEY` e `VITE_SUPABASE_PROJECT_ID`. Configure essas variáveis com os valores do projeto Sismanut3. Use somente a chave publicável no frontend; nunca exponha `service_role` ou outra chave secreta em `VITE_*`, no repositório ou no navegador.

Como o login usa pseudo-emails `{matricula}@senai.app`, desative a confirmação de email em **Authentication → Providers → Email** no projeto Sismanut3.
