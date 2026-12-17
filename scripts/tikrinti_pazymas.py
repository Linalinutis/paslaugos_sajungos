"""Paslaugų pažymų aritmetikos patikra ir ketvirčių suvestinė.

Naudojimas:
    python scripts/tikrinti_pazymas.py duomenys/pazymos_2026_anonimizuota.csv

Tikrina kiekvieną eilutę:
  1. Iš viso = valandos × kaina
  2. Asmens suma = valandos × asmens mokėjimo dydis (jei dydis nurodytas)
  3. Valstybė + savivaldybė + asmens suma = Iš viso
  4. Užpildytas tik vienas finansavimo šaltinis (valstybė ARBA savivaldybė)
Į ketvirčio suvestinę įtraukiamos tik versijos „galutine“ ir „planuota“.
"""
import csv
import sys
from collections import defaultdict

TOL = 0.005  # mažiau nei 1 ct – apvalinimas


def f(v):
    return float(v) if v not in ("", None) else None


def ketvirtis(menuo):
    return (int(menuo[5:7]) - 1) // 3 + 1


def main(kelias):
    klaidos = 0
    suv = defaultdict(lambda: [0, 0.0, 0.0, 0.0, 0.0])
    with open(kelias, encoding="utf-8") as fh:
        for i, r in enumerate(csv.DictReader(fh), start=2):
            h, kaina = f(r["valandos"]), f(r["kaina_eur_val"])
            dydis = f(r["asmens_dydis_eur_val"])
            viso, val, sav, asm = (f(r[k]) for k in ("is_viso", "valstybe", "savivaldybe", "asmens_suma"))
            pastabos = []
            if abs(h * kaina - viso) > TOL:
                pastabos.append(f"Iš viso {viso:.2f} ≠ {h:g} × {kaina:.2f} = {h * kaina:.2f}")
            if dydis is not None and abs(round(h * dydis, 2) - asm) > TOL:
                pastabos.append(f"Asmens suma {asm:.2f} ≠ {h:g} × {dydis:.2f} = {round(h * dydis, 2):.2f}")
            if abs(val + sav + asm - viso) > TOL:
                pastabos.append(f"Valstybė + savivaldybė + asmens = {val + sav + asm:.2f} ≠ {viso:.2f}")
            if val > 0 and sav > 0:
                pastabos.append("Užpildyti abu finansavimo šaltiniai")
            busena = "⚠ " + "; ".join(pastabos) if pastabos else "✔"
            if pastabos:
                klaidos += 1
            print(f"{i:>3} {r['menuo']} {r['paslauga']:<18} {r['kodas']:<6} {r['versija']:<10} {busena}")
            if r["versija"] in ("galutine", "planuota"):
                k = (r["menuo"][:4], ketvirtis(r["menuo"]), r["paslauga"])
                for j, v in enumerate((h, viso, val, sav, asm)):
                    suv[k][j] += v

    print("\nKETVIRČIŲ SUVESTINĖ (galutinės ir planuotos versijos)")
    print(f"{'Metai':<6}{'Ketv.':<6}{'Paslauga':<20}{'Val.':>6}{'Iš viso':>11}{'Valstybė':>11}{'Saviv.':>11}{'Asmens':>9}")
    for (m, k, p), (h, viso, val, sav, asm) in sorted(suv.items()):
        print(f"{m:<6}{k:<6}{p:<20}{h:>6g}{viso:>11.2f}{val:>11.2f}{sav:>11.2f}{asm:>9.2f}")
    print(f"\nEilučių su įspėjimais: {klaidos}")
    return 1 if klaidos else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "duomenys/pazymos_2026_anonimizuota.csv"))
