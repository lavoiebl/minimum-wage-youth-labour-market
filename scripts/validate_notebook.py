"""Lightweight validation for the committed executed notebook."""

from __future__ import annotations

import json
from pathlib import Path


NOTEBOOK = (
    Path(__file__).resolve().parents[1]
    / "notebooks"
    / "minimum_wage_youth_labour_market_analysis.ipynb"
)


def output_text(output: dict) -> str:
    text = output.get("text", "")
    if isinstance(text, list):
        return "".join(str(part) for part in text)
    return str(text)


def main() -> None:
    if not NOTEBOOK.exists():
        raise SystemExit(f"Notebook not found: {NOTEBOOK}")

    with NOTEBOOK.open(encoding="utf-8") as handle:
        notebook = json.load(handle)

    cells = notebook.get("cells", [])
    code_cells = [cell for cell in cells if cell.get("cell_type") == "code"]
    unexecuted = [
        index
        for index, cell in enumerate(cells, start=1)
        if cell.get("cell_type") == "code"
        and cell.get("execution_count") is None
    ]
    errors = [
        (index, output.get("ename", "unknown error"))
        for index, cell in enumerate(cells, start=1)
        for output in cell.get("outputs", [])
        if output.get("output_type") == "error"
    ]

    sources = "\n".join(
        "".join(cell.get("source", [])) for cell in cells
    )
    outputs = "\n".join(
        output_text(output)
        for cell in cells
        for output in cell.get("outputs", [])
    )

    failures: list[str] = []
    if len(cells) < 400:
        failures.append(f"Unexpectedly few notebook cells: {len(cells)}")
    if len(code_cells) < 300:
        failures.append(f"Unexpectedly few code cells: {len(code_cells)}")
    if unexecuted:
        failures.append(f"Unexecuted code cells: {unexecuted}")
    if errors:
        failures.append(f"Error outputs: {errors}")
    if "SQL-based panel validation and summary checks" not in sources:
        failures.append("SQL validation section is missing")
    if "FINAL NOTEBOOK AUDIT PASSED: 13 of 13 checks passed." not in outputs:
        failures.append("Successful final audit output is missing")

    if failures:
        raise SystemExit("\n".join(failures))

    print(
        "Notebook validation passed: "
        f"{len(cells)} cells, {len(code_cells)} executed code cells, "
        "zero error outputs, SQL section present, final audit passed."
    )


if __name__ == "__main__":
    main()
