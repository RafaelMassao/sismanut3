-- ============================================================================
-- Sistema de Manutenção SENAI - Schema inicial
-- Rode este arquivo INTEIRO no SQL Editor do seu projeto Supabase:
-- Use o projeto Supabase exclusivo do Sismanut3; não rode no Sismanut original.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1) TABELAS
-- ----------------------------------------------------------------------------

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  ni_matricula text unique not null,
  nome_completo text not null,
  funcao text not null check (funcao in (
    'Aprendizagem','Técnico','FIC','Docente','Manutenção Predial','Gestão','Admin'
  )),
  created_at timestamptz not null default now()
);

create table if not exists public.maquinas (
  id uuid primary key default gen_random_uuid(),
  codigo text unique not null,
  tipo text not null check (tipo in ('TM','RC','ME','CT','TC','EE')),
  descricao text,
  checklist_key text not null,
  ativo boolean not null default true
);

create table if not exists public.manutencoes_autonomas (
  id uuid primary key default gen_random_uuid(),
  usuario_id uuid not null references public.profiles(id) on delete cascade,
  maquina_id uuid not null references public.maquinas(id) on delete cascade,
  turno text not null check (turno in ('Manhã','Tarde','Noite','Integral')),
  data_hora timestamptz not null default now(),
  status_resultado text not null check (status_resultado in (
    'Liberada','Liberada com Pendência','Não Liberada'
  )),
  respostas_json jsonb not null default '{}'::jsonb,
  observacoes text
);
create index if not exists idx_manut_data on public.manutencoes_autonomas(data_hora desc);
create index if not exists idx_manut_maquina on public.manutencoes_autonomas(maquina_id);

create table if not exists public.alertas_corretivos (
  id uuid primary key default gen_random_uuid(),
  usuario_abertura_id uuid not null references public.profiles(id),
  maquina_id uuid not null references public.maquinas(id) on delete cascade,
  numero_chamado text,
  descricao_problema text,
  status text not null default 'Em Aberto' check (status in ('Em Aberto','Finalizada')),
  data_abertura timestamptz not null default now(),
  data_finalizacao timestamptz,
  usuario_fechamento_id uuid references public.profiles(id)
);
create index if not exists idx_alerta_maquina on public.alertas_corretivos(maquina_id);
create index if not exists idx_alerta_status on public.alertas_corretivos(status);

-- ----------------------------------------------------------------------------
-- 2) GRANTS (obrigatório para a Data API enxergar as tabelas)
-- ----------------------------------------------------------------------------

grant select, insert, update, delete on public.profiles to authenticated;
grant all on public.profiles to service_role;

grant select on public.maquinas to authenticated, anon;
grant all on public.maquinas to service_role;

grant select, insert on public.manutencoes_autonomas to authenticated;
grant all on public.manutencoes_autonomas to service_role;

grant select, insert, update on public.alertas_corretivos to authenticated;
grant all on public.alertas_corretivos to service_role;

-- ----------------------------------------------------------------------------
-- 3) FUNÇÕES AUXILIARES (security definer evita recursão nas policies)
-- ----------------------------------------------------------------------------

create or replace function public.has_funcao(_user_id uuid, _funcao text)
returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = _user_id and funcao = _funcao);
$$;

create or replace function public.is_docente_or_gestao(_user_id uuid)
returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.profiles
    where id = _user_id and funcao in ('Docente','Gestão','Admin')
  );
$$;

-- As funções auxiliares são usadas pelas policies, mas não devem ser chamadas por anon.
revoke execute on function public.has_funcao(uuid, text) from public, anon;
revoke execute on function public.is_docente_or_gestao(uuid) from public, anon;
grant execute on function public.has_funcao(uuid, text) to authenticated, service_role;
grant execute on function public.is_docente_or_gestao(uuid) to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 4) RLS
-- ----------------------------------------------------------------------------

alter table public.profiles enable row level security;
alter table public.maquinas enable row level security;
alter table public.manutencoes_autonomas enable row level security;
alter table public.alertas_corretivos enable row level security;

drop policy if exists "profiles_select_all" on public.profiles;
create policy "profiles_select_all" on public.profiles
  for select to authenticated using (true);

drop policy if exists "profiles_insert_self" on public.profiles;
create policy "profiles_insert_self" on public.profiles
  for insert to authenticated with check (id = auth.uid());

drop policy if exists "profiles_update_self_or_admin" on public.profiles;
create policy "profiles_update_self_or_admin" on public.profiles
  for update to authenticated
  using (id = auth.uid() or public.has_funcao(auth.uid(), 'Admin'))
  with check (id = auth.uid() or public.has_funcao(auth.uid(), 'Admin'));

drop policy if exists "profiles_delete_admin" on public.profiles;
create policy "profiles_delete_admin" on public.profiles
  for delete to authenticated using (public.has_funcao(auth.uid(), 'Admin'));

drop policy if exists "maquinas_read" on public.maquinas;
create policy "maquinas_read" on public.maquinas
  for select to authenticated, anon using (true);

drop policy if exists "manut_insert_self" on public.manutencoes_autonomas;
create policy "manut_insert_self" on public.manutencoes_autonomas
  for insert to authenticated with check (usuario_id = auth.uid());

drop policy if exists "manut_select" on public.manutencoes_autonomas;
create policy "manut_select" on public.manutencoes_autonomas
  for select to authenticated
  using (usuario_id = auth.uid() or public.is_docente_or_gestao(auth.uid()));

drop policy if exists "alerta_select" on public.alertas_corretivos;
create policy "alerta_select" on public.alertas_corretivos
  for select to authenticated using (true);

drop policy if exists "alerta_insert_docente" on public.alertas_corretivos;
create policy "alerta_insert_docente" on public.alertas_corretivos
  for insert to authenticated with check (
    public.has_funcao(auth.uid(), 'Docente') or public.has_funcao(auth.uid(), 'Admin')
  );

drop policy if exists "alerta_update_docente" on public.alertas_corretivos;
create policy "alerta_update_docente" on public.alertas_corretivos
  for update to authenticated using (
    public.has_funcao(auth.uid(), 'Docente') or public.has_funcao(auth.uid(), 'Admin')
  );

-- ----------------------------------------------------------------------------
-- 5) SEED DAS MÁQUINAS
-- ----------------------------------------------------------------------------

insert into public.maquinas (codigo, tipo, descricao, checklist_key, ativo) values
  ('CT-01','CT','Centro de Usinagem Discovery 760','discovery_760',true),
  ('CT-02','CT','Centro de Usinagem D800 01','d800',true),
  ('CT-03','CT','Centro de Usinagem D800 02','d800',true),
  ('CT-04','CT','Centro de Usinagem Veker 1066','veker_1066',true),
  ('TC-01','TC','Torno CNC Centur 30D','centur_30d',true),
  ('TC-02','TC','Torno CNC GL250 M','gl250_m',true),
  ('CT-05','CT','Centro de Usinagem MILL E 500 U','mill_e_500_u',true),
  ('EE-01','EE','Eletroerosão FORM E 350 01','form_e_350',true),
  ('EE-02','EE','Eletroerosão FORM E 350 02','form_e_350',true),
  ('EE-03','EE','Eletroerosão EDM 500 NC','edm_500_nc',true),
  ('CT-06','CT','Centro de Usinagem α-C400iC','alpha_c400ic',true)
on conflict (codigo) do nothing;

-- ----------------------------------------------------------------------------
-- 6) CRIA O USUÁRIO ADMIN (login: admin / senha: 1073357)
-- ----------------------------------------------------------------------------

do $$
declare v_uid uuid;
begin
  select id into v_uid from auth.users where email = 'admin@senai.app';

  if v_uid is null then
    v_uid := gen_random_uuid();
    insert into auth.users (
      id, instance_id, aud, role, email, encrypted_password,
      email_confirmed_at, created_at, updated_at,
      raw_app_meta_data, raw_user_meta_data, is_super_admin
    ) values (
      v_uid, '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated',
      'admin@senai.app', crypt('1073357', gen_salt('bf')),
      now(), now(), now(),
      '{"provider":"email","providers":["email"]}'::jsonb, '{}'::jsonb, false
    );
    insert into auth.identities (id, user_id, identity_data, provider, provider_id, last_sign_in_at, created_at, updated_at)
    values (
      gen_random_uuid(), v_uid,
      jsonb_build_object('sub', v_uid::text, 'email','admin@senai.app'),
      'email', 'admin@senai.app', now(), now(), now()
    );
  end if;

  insert into public.profiles (id, ni_matricula, nome_completo, funcao)
  values (v_uid, 'admin', 'Administrador do Sistema', 'Admin')
  on conflict (id) do update set funcao = 'Admin';
end $$;
