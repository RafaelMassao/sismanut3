# Deploy na Vercel

Este projeto está pronto para ser publicado na Vercel.

## 1. Suba o código no GitHub
Use o botão **GitHub → Connect** no canto superior direito do Lovable para exportar o projeto para um repositório.

## 2. Importe na Vercel
1. Acesse https://vercel.com/new
2. Selecione o repositório que você acabou de criar.
3. **Framework Preset**: deixe em **Other** (o `vercel.json` já configura tudo).
4. **Build Command**: `vite build` (já vem do `vercel.json`).
5. **Output Directory**: `.vercel/output` (já vem do `vercel.json`).

## 3. Configure as variáveis de ambiente
No projeto Vercel do **Sismanut3**, em **Settings → Environment Variables**, configure os valores do novo Supabase. Não reutilize as variáveis do Sismanut1:

| Nome | Valor |
|------|-------|
| `VITE_SUPABASE_URL` | `https://yhawowvsvckemzfevfce.supabase.co` |
| `VITE_SUPABASE_PUBLISHABLE_KEY` | chave publicável do projeto Supabase Sismanut3 (também em `.env`) |
| `VITE_SUPABASE_PROJECT_ID` | `yhawowvsvckemzfevfce` |
| `NITRO_PRESET` | `vercel` |

As variáveis definidas na Vercel têm precedência sobre `.env`. Antes de habilitar um deploy do Sismanut3, confira que Preview/Production usam a URL e a chave publicável do novo projeto, nunca as do Sismanut1.

## 4. Deploy
Clique em **Deploy**. A Vercel vai rodar `bun install` + `vite build` e publicar automaticamente como Serverless Functions (SSR do TanStack Start).

## Observações
- O projeto Supabase do Sismanut3 é independente da hospedagem e não deve compartilhar o backend do Sismanut1.
- A cada push no GitHub a Vercel faz redeploy automático.
- Domínio customizado: configure em **Settings → Domains** na Vercel.
