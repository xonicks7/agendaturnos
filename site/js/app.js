// Horarios simulados (no provienen de una base de datos)
const horarios = [
  { esp: "Medicina general", prof: "Dra. A. Rojas",  dia: "Lunes",     hora: "09:00", centro: "Centro Viña" },
  { esp: "Medicina general", prof: "Dr. P. Soto",    dia: "Martes",    hora: "15:30", centro: "Centro Quilpué" },
  { esp: "Pediatría",        prof: "Dra. C. Muñoz",  dia: "Lunes",     hora: "10:30", centro: "Centro Viña" },
  { esp: "Ginecología",      prof: "Dra. M. Vera",   dia: "Miércoles", hora: "11:00", centro: "Centro Valparaíso" },
  { esp: "Traumatología",    prof: "Dr. J. Fuentes", dia: "Jueves",    hora: "08:30", centro: "Centro Quilpué" },
  { esp: "Odontología",      prof: "Dr. R. Lagos",   dia: "Viernes",   hora: "16:00", centro: "Centro Valparaíso" },
  { esp: "Kinesiología",     prof: "Klgo. F. Díaz",  dia: "Martes",    hora: "18:00", centro: "Centro Viña" }
];

const tabla = document.getElementById("tabla-horarios");
const filtro = document.getElementById("filtro");

function render(especialidad) {
  tabla.innerHTML = "";
  horarios
    .filter(h => especialidad === "todas" || h.esp === especialidad)
    .forEach(h => {
      const tr = document.createElement("tr");
      [h.esp, h.prof, h.dia, h.hora, h.centro].forEach(v => {
        const td = document.createElement("td");
        td.textContent = v;
        tr.appendChild(td);
      });
      tabla.appendChild(tr);
    });
}

[...new Set(horarios.map(h => h.esp))].forEach(esp => {
  const opt = document.createElement("option");
  opt.value = esp;
  opt.textContent = esp;
  filtro.appendChild(opt);
});

filtro.addEventListener("change", e => render(e.target.value));
render("todas");
