interface AbadaBelt {
  belt: string;
  category: string;
  number: number;
}
export const abadaBelts: AbadaBelt[] = [
  // categoria: aluno
  {belt: "CRUA", category: "aluno", number: 0},
  {belt: "PONTA CRUA AMARELA", category: "aluno", number: 1},
  {belt: "PONTA AMARELA", category: "aluno", number: 2},
  {belt: "PONTA AMARELA LARANJA", category: "aluno", number: 3},
  {belt: "PONTA LARANJA", category: "aluno", number: 4},
  {belt: "PONTA LARANJA AZUL", category: "aluno", number: 5},
  {belt: "PONTA AZUL", category: "aluno", number: 6},
  {belt: "CRUA AMARELA", category: "aluno", number: 7},
  {belt: "AMARELA", category: "aluno", number: 8},
  {belt: "CRUA LARANJA", category: "aluno", number: 9},
  {belt: "AMARELA LARANJA", category: "aluno", number: 10},
  {belt: "LARANJA", category: "aluno", number: 11},
  {belt: "CRUA AZUL", category: "aluno", number: 12},
  {belt: "AMARELA AZUL", category: "aluno", number: 13},
  {belt: "LARANJA AZUL", category: "aluno", number: 14},
  // categoria: graduado
  {belt: "AZUL", category: "graduado", number: 15},
  {belt: "AZUL VERDE", category: "graduado", number: 16},
  {belt: "VERDE", category: "graduado", number: 17},
  {belt: "VERDE ROXA", category: "graduado", number: 18},
  // categoria: instrutor
  {belt: "ROXA", category: "instrutor", number: 19},
  {belt: "ROXA MARROM", category: "instrutor", number: 20},
  // categoria: professor
  {belt: "MARROM", category: "professor", number: 21},
  {belt: "MARROM VERMELHA", category: "professor", number: 22},
  // categoria: instrutor baobá
  {belt: "ROXA AMARELA", category: "instrutor baobá", number: 23},
  {belt: "ROXA LARANJA", category: "instrutor baobá", number: 24},
  {belt: "ROXA AZUL", category: "instrutor baobá", number: 25},
  // categoria: professor baobá
  {belt: "MARROM AMARELA", category: "professor baobá", number: 26},
  {belt: "MARROM LARANJA", category: "professor baobá", number: 27},
  {belt: "MARROM AZUL", category: "professor baobá", number: 28},
  {belt: "MARROM VERDE", category: "professor baobá", number: 29},
  {belt: "MARROM BRANCA", category: "professor baobá", number: 30},
  // categoria: mestrando
  {belt: "VERMELHA", category: "mestrando", number: 31},
  // categoria: mestre
  {belt: "VERMELHA BRANCA", category: "mestre", number: 32},
  {belt: "BRANCA", category: "mestre", number: 33},
];


export const STATE_TO_REGION: Record<string, string> = {
  // Sul
  "PR": "sul",
  "RS": "sul",
  "SC": "sul",
  "Paraná": "sul",
  "Rio Grande do Sul": "sul",
  "Santa Catarina": "sul",

  // Sudeste
  "SP": "sudeste",
  "RJ": "sudeste",
  "MG": "sudeste",
  "ES": "sudeste",
  "São Paulo": "sudeste",
  "Rio de Janeiro": "sudeste",
  "Minas Gerais": "sudeste",
  "Espírito Santo": "sudeste",

  // Centro-Oeste
  "MT": "centro_oeste",
  "MS": "centro_oeste",
  "GO": "centro_oeste",
  "DF": "centro_oeste",
  "Mato Grosso": "centro_oeste",
  "Mato Grosso do Sul": "centro_oeste",
  "Goiás": "centro_oeste",
  "Distrito Federal": "centro_oeste",

  // Nordeste
  "BA": "nordeste",
  "PE": "nordeste",
  "CE": "nordeste",
  "RN": "nordeste",
  "PB": "nordeste",
  "MA": "nordeste",
  "AL": "nordeste",
  "SE": "nordeste",
  "PI": "nordeste",
  "Bahia": "nordeste",
  "Pernambuco": "nordeste",
  "Ceará": "nordeste",
  "Rio Grande do Norte": "nordeste",
  "Paraíba": "nordeste",
  "Maranhão": "nordeste",
  "Alagoas": "nordeste",
  "Sergipe": "nordeste",
  "Piauí": "nordeste",

  // Norte
  "AM": "norte",
  "PA": "norte",
  "AC": "norte",
  "RR": "norte",
  "RO": "norte",
  "AP": "norte",
  "TO": "norte",
  "Amazonas": "norte",
  "Pará": "norte",
  "Acre": "norte",
  "Roraima": "norte",
  "Rondônia": "norte",
  "Amapá": "norte",
  "Tocantins": "norte",
};

export const GRADUATED_CATEGORIES = new Set([
  "graduado",
  "instrutor",
  "professor",
  "instrutor baobá",
  "professor baobá",
  "mestrando",
  "mestre",
]);
