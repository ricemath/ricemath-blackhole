/** One row of the generated table: one function of the C header. */
export interface Entry {
  id: string;
  module: string;
  js: string;
  args: string[];
  text: boolean;
  with: boolean;
  u: "settings" | "nosettings" | null;
  propagate: boolean;
}

/** The error that a function gives to Excel when Office.js is not present (tests, Node). */
export class ExcelError extends Error {
  readonly code: "#VALUE!" | "#NUM!";
  readonly argument: string | null;
  constructor(code: "#VALUE!" | "#NUM!", message: string, argument: string | null) {
    super(`${code} ${message}`);
    this.name = "ExcelError";
    this.code = code;
    this.argument = argument;
  }
}
