# Configuração do Supabase (sua conta)

Este projeto usa um projeto Supabase próprio; o Sismanut3 não deve compartilhar o
backend do Sismanut original. Antes de executar SQL, confira que a URL configurada
no ambiente do Sismanut3 aponta para um projeto Supabase separado.

## Passo 1 — Rodar o schema

1. Acesse o SQL Editor do projeto Supabase **do Sismanut3**.
2. Cole o conteúdo de [`00001_init.sql`](./00001_init.sql) e clique em **Run**.
3. Vai criar: tabelas, RLS, seed dos 11 equipamentos CNC e o usuário **admin / 1073357**.

## Migração de uma base existente

Se o Sismanut3 já tiver uma base Supabase com o schema anterior, não rode o
`00001_init.sql` novamente. Confira primeiro que está no projeto Supabase exclusivo
do Sismanut3 e execute [`00009_catalogo_setor_cnc.sql`](./00009_catalogo_setor_cnc.sql).
Essa migração marca o catálogo antigo como inativo e cria os novos equipamentos;
ela não apaga máquinas, manutenções nem alertas existentes.

Depois, confirme que o ambiente de execução/deploy do Sismanut3 também usa as
credenciais do Supabase exclusivo dele. Não copie `.env` do Sismanut original para
um deploy separado.

## Passo 2 — Desabilitar confirmação de email

Como o sistema usa pseudo-emails (`{matricula}@senai.app`), os usuários não recebem email real.

1. Vá em **Authentication → Providers → Email**
2. Desative **"Confirm email"**
3. Salve.

## Passo 3 — Pronto

O app já está configurado com suas credenciais (em `.env`). Faça login com:
- **Aba Gestão** → usuário `admin` / senha `1073357`

A partir do admin você pode promover usuários cadastrados a Gestão/Docente/etc.
