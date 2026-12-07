-- Torna o painel /tv um quiosque público (sem login), limitando as colunas anon
-- às informações consumidas pela tela; não expõe matrícula/função dos perfis.

revoke select on public.profiles from anon;
grant select (id, nome_completo) on public.profiles to anon;
revoke select on public.manutencoes_autonomas from anon;
grant select (id, maquina_id, usuario_id, turno, data_hora, status_resultado)
  on public.manutencoes_autonomas to anon;
revoke select on public.alertas_corretivos from anon;
grant select (id, maquina_id, status, data_abertura, usuario_abertura_id)
  on public.alertas_corretivos to anon;
-- maquinas já tem grant para anon (00001_init.sql)

-- Políticas de leitura para anon (somente SELECT)
drop policy if exists "profiles_select_anon_tv" on public.profiles;
create policy "profiles_select_anon_tv" on public.profiles
  for select to anon using (true);

drop policy if exists "manut_select_anon_tv" on public.manutencoes_autonomas;
create policy "manut_select_anon_tv" on public.manutencoes_autonomas
  for select to anon using (true);

drop policy if exists "alerta_select_anon_tv" on public.alertas_corretivos;
create policy "alerta_select_anon_tv" on public.alertas_corretivos
  for select to anon using (status = 'Em Aberto');
