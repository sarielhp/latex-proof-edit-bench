const sorter = document.getElementById("grader");
if (sorter) {
  const table = document.querySelector("#ranking table");
  const body = table.tBodies[0];
  const rows = Array.from(body.rows);
  const original = new Map(Array.from(table.rows, row => [row, Array.from(row.cells)]));

  function showRanking() {
    const opus = new URLSearchParams(location.search).get("grader") === "opus";
    sorter.value = opus ? "opus" : "astra";
    const columns = opus ? [4, 1, 5, 6, 0, 2, 3] : [0, 1, 2, 3, 4, 5, 6];
    for (const [row, cells] of original) {
      row.append(...columns.map(index => cells[index]));
    }
    const rank = row => Number(row.cells[0].textContent);
    rows.sort((a, b) => rank(a) - rank(b) || a.cells[1].textContent.localeCompare(b.cells[1].textContent));
    body.append(...rows);
    for (const row of rows) row.classList.toggle("winner", rank(row) === 1);
    for (const cell of table.tHead.rows[0].cells) cell.removeAttribute("aria-sort");
    table.tHead.rows[0].cells[0].setAttribute("aria-sort", "ascending");
    table.parentElement.scrollLeft = 0;
  }

  sorter.addEventListener("change", () => {
    const url = new URL(location.href);
    url.searchParams.set("grader", sorter.value);
    url.hash = "sorting";
    history.pushState(null, "", url);
    showRanking();
  });
  window.addEventListener("popstate", showRanking);
  document.getElementById("sorting").hidden = false;
  showRanking();
}
