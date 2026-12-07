import type { MachineType, Maquina } from "@/lib/db/types";
import { CHECKLISTS, type ChecklistDef, type ItemCategoria } from "@/lib/checklists";

interface NovoItem {
  pergunta: string;
  categoria: "ROTINA" | "SEGURANÇA";
}

const rotina = (pergunta: string): NovoItem => ({ pergunta, categoria: "ROTINA" });
const seguranca = (pergunta: string): NovoItem => ({ pergunta, categoria: "SEGURANÇA" });

function criarChecklist(prefixo: string, itens: NovoItem[]): ChecklistDef {
  const categorias = [...new Set(itens.map((item) => item.categoria))];
  return {
    itens: itens.map((item, index) => ({
      id: `${prefixo}_${String(index + 1).padStart(2, "0")}`,
      numero: index + 1,
      pergunta: item.pergunta,
      categoria: item.categoria,
    })),
    observacoes: categorias.map((categoria) => ({
      id: `${prefixo}_obs_${categoria.toLowerCase()}`,
      categoria,
      rotulo:
        categoria === "SEGURANÇA"
          ? "Observações de segurança (explique qualquer item não conforme)"
          : "Observações da rotina (explique qualquer item não realizado)",
    })),
  };
}

// Formulários transcritos das 11 guias preenchidas da planilha.
// D800_1/D800_2 e FORM E 350 1/2 compartilham o mesmo modelo de checklist.
export const CHECKLISTS_CNC: Record<string, ChecklistDef> = {
  discovery_760: criarChecklist("discovery760", [
    rotina("Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário)"),
    rotina("Verificar o nível de óleo lubrificante (VG 68) e completar se necessário"),
    rotina("Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%)"),
    seguranca("Verificar o nível de óleo pneumático (VG 10)"),
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    rotina("Verificar o condensador da unidade de conservação (drenar se necessário)"),
    seguranca("Verificar se a pressão pneumática geral está entre 4 e 6 bar"),
    seguranca("Verificar se a pressão pneumática do fuso está entre 0,5 e 1 bar"),
    rotina(
      "Verificar o nível do óleo lubrificante da caixa de separação (descartar se necessário)",
    ),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento dos botões de emergência"),
    seguranca("Verificar o funcionamento do sensor da porta dianteira"),
    seguranca("Verificar o funcionamento do sensor da porta direita"),
    seguranca("Verificar o funcionamento do sensor da porta esquerda"),
    seguranca("Verificar o funcionamento da chave de liberação de serviço com a porta aberta"),
    seguranca("Verificar o funcionamento do botão de soltar a ferramenta"),
    rotina("Limpar o cone do fuso (eixo-árvore)"),
    seguranca("Executar o programa de pré-aquecimento"),
    rotina("Realizar teste de funcionamento do transportador de cavaco"),
  ]),

  d800: criarChecklist("d800", [
    rotina("Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário)"),
    rotina("Verificar o nível de óleo lubrificante (VG 68) e completar se necessário"),
    rotina("Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%)"),
    seguranca("Verificar o nível de óleo pneumático (VG 32)"),
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    seguranca("Verificar se a pressão pneumática geral está em 5 bar"),
    rotina("Verificar o condensador da unidade de conservação geral (drenar se necessário)"),
    rotina(
      "Verificar o nível do óleo lubrificante da caixa de separação (descartar se necessário)",
    ),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento dos botões de emergência"),
    seguranca("Verificar o funcionamento do sensor da porta dianteira"),
    seguranca("Verificar o funcionamento da chave de liberação de serviço com a porta aberta"),
    rotina("Verificar o condensador da unidade de conservação do cabeçote (drenar se necessário)"),
    rotina(
      "Verificar o condensador da unidade de conservação da régua óptica (drenar se necessário)",
    ),
    seguranca("Verificar se a pressão pneumática do cabeçote está em 1 bar"),
    seguranca("Verificar se a pressão pneumática da régua óptica está em 1 bar"),
    seguranca("Verificar o funcionamento do botão de soltar a ferramenta"),
    rotina("Limpar o cone do fuso (eixo-árvore)"),
    seguranca("Executar o programa de pré-aquecimento"),
  ]),

  veker_1066: criarChecklist("veker1066", [
    rotina("Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário)"),
    rotina("Verificar o nível de óleo lubrificante (VG 68) e completar se necessário"),
    rotina("Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%)"),
    seguranca("Verificar o nível de óleo pneumático (VG 22)"),
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    rotina("Verificar o condensador da unidade de conservação (drenar se necessário)"),
    seguranca("Verificar se a pressão pneumática geral está em 6 bar"),
    rotina(
      "Verificar o nível do óleo lubrificante da caixa de separação (descartar se necessário)",
    ),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento dos botões de emergência"),
    seguranca("Verificar o funcionamento do sensor da porta dianteira"),
    seguranca("Verificar se a porta direita está trancada"),
    seguranca("Verificar se a porta esquerda está trancada"),
    seguranca("Verificar o funcionamento do botão de liberação de serviço com a porta aberta"),
    seguranca("Verificar o funcionamento do botão de soltar a ferramenta"),
    rotina("Limpar o cone do fuso (eixo-árvore)"),
    seguranca("Executar o programa de pré-aquecimento"),
    rotina("Realizar teste de funcionamento do transportador de cavaco"),
  ]),

  centur_30d: criarChecklist("centur30d", [
    rotina("Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário)"),
    rotina("Verificar o nível de óleo lubrificante (VG 68) e completar se necessário"),
    rotina("Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%)"),
    seguranca("Verificar o nível de óleo hidráulico (VG 32)"),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento do botão de emergência"),
    seguranca("Verificar se a porta traseira está trancada"),
    seguranca("Verificar o funcionamento do sensor da porta direita"),
    seguranca("Verificar o funcionamento do sensor da porta esquerda"),
    seguranca("Verificar o funcionamento da chave de liberação de serviço com a porta aberta"),
    seguranca("Executar o programa de pré-aquecimento"),
    rotina("Verificar a limpeza da bandeja de cavaco"),
  ]),

  gl250_m: criarChecklist("gl250m", [
    rotina("Verificar a limpeza do filtro de ar do painel elétrico (e limpar se necessário)"),
    rotina("Verificar o nível de óleo lubrificante (VG 68) e completar se necessário"),
    rotina("Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%)"),
    seguranca("Verificar o nível de óleo hidráulico (VG 32)"),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento do botão de emergência"),
    seguranca("Verificar o funcionamento do sensor da porta dianteira"),
    seguranca("Verificar o funcionamento da chave de liberação de serviço com a porta aberta"),
    seguranca("Executar o programa de pré-aquecimento"),
    rotina("Verificar o funcionamento da esteira"),
  ]),

  mill_e_500_u: criarChecklist("mille500u", [
    rotina("Verificar a limpeza do filtro de ar da geladeira (e limpar se necessário)"),
    rotina("Verificar o nível de óleo solúvel (completar se necessário na diluição de 5%)"),
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    rotina("Verificar a quantidade de manta do óleo solúvel (descartar se necessário)"),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento do sensor da porta dianteira"),
    seguranca("Verificar o funcionamento do botão de liberação de serviço com a porta aberta"),
    seguranca("Verificar o funcionamento do botão de soltar a ferramenta"),
    seguranca("Executar o programa de pré-aquecimento"),
    rotina("Realizar teste de funcionamento do transportador de cavaco"),
  ]),

  form_e_350: criarChecklist("forme350", [
    rotina("Verificar a limpeza dos dois filtros de ar da geladeira (e limpar se necessário)"),
    rotina("Verificar o fluido da geladeira (completar se necessário com água desmineralizada)"),
    rotina(
      "Verificar o nível de óleo lubrificante (VG 68); bombear duas a três vezes ao ligar a máquina",
    ),
    rotina("Verificar o nível de óleo dielétrico (completar se necessário)"),
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
    seguranca("Verificar o funcionamento do sensor da porta dianteira"),
  ]),

  edm_500_nc: criarChecklist("edm500nc", [
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
  ]),

  alpha_c400ic: criarChecklist("alphac400ic", [
    seguranca("Abrir lentamente a válvula de esfera do ar comprimido, atentando-se ao limite"),
    seguranca("Acionar a chave geral e verificar o funcionamento da máquina"),
  ]),
};

export function checklistDaMaquina(
  maquina: Pick<Maquina, "tipo" | "checklist_key">,
): ChecklistDef | null {
  const chave = maquina.checklist_key;
  if (chave && CHECKLISTS_CNC[chave]) return CHECKLISTS_CNC[chave];
  return CHECKLISTS[maquina.tipo as keyof typeof CHECKLISTS] ?? null;
}

export function categoriasDoChecklist(def: ChecklistDef): ItemCategoria[] {
  const ordem: ItemCategoria[] = ["LUBRIFICAÇÃO", "ROTINA", "SEGURANÇA"];
  const presentes = new Set(def.itens.map((item) => item.categoria));
  return ordem.filter((categoria) => presentes.has(categoria));
}
