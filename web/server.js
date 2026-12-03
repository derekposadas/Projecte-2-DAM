"use strict";

const http = require("node:http");
const fs = require("node:fs");
const path = require("node:path");

const PORT = Number(process.env.PORT) || 3000;
const PRODUCTES_PATH = path.join(__dirname, "json", "productes.json");

const pages = new Map([
  ["/", ["index.html", "text/html; charset=utf-8"]],
  ["/index.html", ["index.html", "text/html; charset=utf-8"]],
  ["/script.js", ["script.js", "text/javascript; charset=utf-8"]],
  ["/estils.css", ["estils.css", "text/css; charset=utf-8"]]
]);

const server = http.createServer((request, response) => {
  let pathname;

  try {
    pathname = new URL(request.url, `http://${request.headers.host || "localhost"}`).pathname;
  } catch {
    response.writeHead(400, { "Content-Type": "text/plain; charset=utf-8" });
    response.end("Solicitud no válida.");
    return;
  }

  if (pathname === "/api/productes") {
    if (request.method !== "GET") {
      response.writeHead(405, {
        "Allow": "GET",
        "Content-Type": "text/plain; charset=utf-8"
      });
      response.end("Método no permitido.");
      return;
    }

    fs.readFile(PRODUCTES_PATH, (error, data) => {
      if (error) {
        console.error("No se pudo leer json/productes.json:", error);
        response.writeHead(500, { "Content-Type": "application/json; charset=utf-8" });
        response.end(JSON.stringify({ error: "No se pudieron cargar los productos." }));
        return;
      }

      response.writeHead(200, { "Content-Type": "application/json; charset=utf-8" });
      response.end(data);
    });
    return;
  }

  const page = pages.get(pathname);
  if (request.method !== "GET" || !page) {
    response.writeHead(request.method === "GET" ? 404 : 405, {
      "Content-Type": "text/plain; charset=utf-8"
    });
    response.end(request.method === "GET" ? "No encontrado." : "Método no permitido.");
    return;
  }

  fs.readFile(path.join(__dirname, page[0]), (error, data) => {
    if (error) {
      console.error(`No se pudo leer ${page[0]}:`, error);
      response.writeHead(500, { "Content-Type": "text/plain; charset=utf-8" });
      response.end("No se pudo cargar la página.");
      return;
    }

    response.writeHead(200, { "Content-Type": page[1] });
    response.end(data);
  });
});

server.listen(PORT, () => {
  console.log(`Servidor disponible en http://localhost:${PORT}`);
});
