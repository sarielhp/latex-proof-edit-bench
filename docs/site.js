const sorter = document.getElementById("grader");
if (sorter) {
  const table = document.querySelector("#ranking table");
  const body = table.tBodies[0];
  const rows = Array.from(body.rows);
  function applyOrder() {
    const column = Number(sorter.value);
    const rank = row => Number(row.cells[column].textContent);
    rows.sort((a, b) => rank(a) - rank(b) || a.cells[1].textContent.localeCompare(b.cells[1].textContent));
    body.append(...rows);
    for (const row of rows) row.classList.toggle("winner", rank(row) === 1);
    for (const cell of table.tHead.rows[0].cells) cell.removeAttribute("aria-sort");
    table.tHead.rows[0].cells[column].setAttribute("aria-sort", "ascending");
  }
  sorter.addEventListener("change", applyOrder);
  document.getElementById("sorting").hidden = false;
  applyOrder();
}
