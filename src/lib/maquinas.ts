import type { Maquina, MachineType } from "@/lib/db/types";

export const TIPO_LABEL: Record<MachineType, string> = {
  CT: "Centro de Usinagem",
  TC: "Torno CNC",
  EE: "Eletroerosão",
  TM: "Torno Mecânico (legado)",
  RC: "Retífica Cilíndrica (legado)",
  ME: "Moto Esmeril (legado)",
};

// Only show machine families in the current CNC catalog in the selection forms.
export const ORDEM_TIPOS_MAQUINA: MachineType[] = ["CT", "TC", "EE"];

export function agruparMaquinas<T extends Pick<Maquina, "tipo">>(
  maquinas: T[],
): Record<MachineType, T[]> {
  const grupos: Record<MachineType, T[]> = {
    CT: [],
    TC: [],
    EE: [],
    TM: [],
    RC: [],
    ME: [],
  };
  for (const maquina of maquinas) grupos[maquina.tipo].push(maquina);
  return grupos;
}

export function formatarNomeMaquina(maquina: Pick<Maquina, "codigo" | "descricao">): string {
  return maquina.descricao ? `${maquina.codigo} — ${maquina.descricao}` : maquina.codigo;
}
