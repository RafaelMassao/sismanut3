-- Migração do catálogo do setor CNC para Sismanut3.
-- Preserva máquinas, manutenções e alertas antigos; apenas marca o catálogo
-- anterior como inativo para que deixe de aparecer nas telas operacionais.
-- Execute no projeto Supabase EXCLUSIVO do Sismanut3, após conferir a URL do projeto.

begin;

alter table public.maquinas
  add column if not exists checklist_key text,
  add column if not exists ativo boolean not null default true;

-- Mantém a associação dos equipamentos antigos aos formulários históricos.
update public.maquinas
set checklist_key = case tipo
  when 'TM' then 'legado_tm'
  when 'RC' then 'legado_rc'
  when 'ME' then 'legado_me'
  else checklist_key
end
where checklist_key is null or btrim(checklist_key) = '';

-- Amplia a restrição existente para as famílias do novo setor.
do $$
declare
  restricao record;
begin
  for restricao in
    select conname
    from pg_constraint
    where conrelid = 'public.maquinas'::regclass
      and contype = 'c'
      and pg_get_constraintdef(oid) ilike '%tipo%'
  loop
    execute format('alter table public.maquinas drop constraint %I', restricao.conname);
  end loop;
end $$;

alter table public.maquinas
  add constraint maquinas_tipo_check check (tipo in ('TM','RC','ME','CT','TC','EE'));

alter table public.maquinas alter column checklist_key set not null;
create index if not exists idx_maquinas_ativo_codigo on public.maquinas(ativo, codigo);

-- Arquivamento reversível: não há DELETE e as FKs/históricos permanecem intactos.
update public.maquinas
set ativo = false
where tipo in ('TM','RC','ME');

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
on conflict (codigo) do update set
  tipo = excluded.tipo,
  descricao = excluded.descricao,
  checklist_key = excluded.checklist_key,
  ativo = true;

commit;

-- Conferência pós-migração (esperado: 11 ativos, anteriores inativos):
-- select ativo, tipo, codigo, descricao, checklist_key from public.maquinas order by ativo desc, codigo;
