import type { Maquina } from "@/lib/db/types";
import { ORDEM_TIPOS_MAQUINA } from "@/lib/maquinas";

// Mantém as novas famílias CNC agrupadas e ordenadas pelo número do código.
export function sortMaquinas<T extends Pick<Maquina, "codigo" | "tipo">>(arr: T[]): T[] {
  const num = (codigo: string) => {
    const m = codigo.match(/(\d+)/);
    return m ? parseInt(m[1], 10) : Number.MAX_SAFE_INTEGER;
  };
  return [...arr].sort((a, b) => {
    const aType = ORDEM_TIPOS_MAQUINA.indexOf(a.tipo);
    const bType = ORDEM_TIPOS_MAQUINA.indexOf(b.tipo);
    if (aType !== bType) return aType - bType;
    if (a.tipo === b.tipo) return num(a.codigo) - num(b.codigo);
    return a.codigo.localeCompare(b.codigo, "pt-BR", { numeric: true });
  });
}
