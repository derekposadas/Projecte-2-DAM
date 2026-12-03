"use strict";

const estat = document.querySelector("#estat");

async function carregaProductes() {
  const respuesta = await fetch("/api/productes");

  if (!respuesta.ok) {
    throw new Error(`Error HTTP ${respuesta.status}`);
  }

  const datos = await respuesta.json();
  const productes = datos.productes;

  if (!Array.isArray(productes)) {
    throw new Error("La respuesta no contiene un array 'productes'.");
  }

  return productes;
}

async function iniciar() {
  estat.textContent = "Cargando datos…";

  try {
    const productes = await carregaProductes();

    console.log(productes);
    console.log("¿Es un array?", Array.isArray(productes));
    console.log("Nombre del primer perfume:", productes[0]?.nom);

    estat.textContent = "Datos recibidos. Revisa la consola.";
    return productes;
  } catch (error) {
    console.error("No se pudieron leer los productos:", error);
    estat.textContent = error.message;
  }
}

let productes = iniciar();
console.log("Pord = "+productes);