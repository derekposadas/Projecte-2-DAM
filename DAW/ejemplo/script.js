"use strict";

const selector = document.querySelector("#fitxer-json");
// --------------------------------------------------------------------------------
selector.addEventListener("change", () => {
  const [fitxer] = selector.files;

  if (fitxer) {
    carregaDades(fitxer);
  }
});
// ---------------------------------------------------------------------------------
async function carregaDades(fitxer) {
  const idCarrega = ++carregaActual;
  /*
  Control de peticions concurrents (idCarrega = ++carregaActual): És un patró molt intel·ligent per evitar condicions de carrera (race conditions). Si l'usuari fa clic dues vegades seguides o canvia d'arxiu ràpidament, només s'executarà mostraDades(dades) per a l'última petició iniciada (idCarrega === carregaActual), ignorant les anteriors que hagin trigat més a respondre.
  */
  resultat.hidden = true;
  estat.textContent = "S’està carregant el fitxer…";

  try {
    let dades;

    if (fitxer) { // petició local -> resposta directe
      dades = JSON.parse(await fitxer.text());
    } else { // petició Asincrona -> esperant la resposta
      const resposta = await fetch("llibres.json");

      if (!resposta.ok) {
        throw new Error(`El servidor ha retornat l’error HTTP ${resposta.status}.`);
      }

      dades = await resposta.json(); // petició Asincrona -> quan tinguem la informació, es desarà dins la variable 'dades'
    }

    if (idCarrega === carregaActual) {
      mostraDades(dades);
      estat.textContent = "Dades carregades.";
    }
  }  //---- fi try --------
  catch (error) {
    if (idCarrega === carregaActual) {
      estat.textContent = error instanceof SyntaxError
        ? "El fitxer conté JSON invàlid."
        : (error instanceof TypeError
          ? "No s’ha pogut llegir el fitxer. Prova de seleccionar-lo manualment."
          : error.message);
    }
  } // fi catch
} // fi funció Asincrona carregaDades
/*
• async / await: Permet escriure codi asíncron que es llegeix de dalt a baix de manera molt clara, pausant l'execució dins la funció fins que el servidor respon, però sense bloquejar la resta del navegador.
• fetch(url): Envia la petició HTTP (per defecte de tipus GET) en segon pla.
• resposta.json(): Llegeix el flux de dades que arriba del servidor i el transforma en un objecte manipulable per JavaScript.
• try / catch: És imprescindible per gestionar errors de xarxa (per exemple, si l'usuari es queda sense internet) o errors HTTP (com un 404 Not Found).


*/


// ---------------------------------------------------------------------------------

const estat = document.querySelector("#estat");
const resultat = document.querySelector("#resultat");
let carregaActual = 0;
// ---------------------------------------------------------------------------------
function mostraDades(dades) {
  const llibres = dades?.llibres;
  /*
  L'operador ?. s'anomena encadenament opcional (Optional Chaining) i serveix per evitar que l'aplicació peti si l'objecte dades arriba buit (null o undefined) des del servidor.
  
  Si és null o undefined, atura la lectura de forma segura i assigna undefined a la variable llibres sense llançar cap error.


  Combinació amb valors per defecte: És molt habitual combinar-lo amb l'operador de coalescència nul·la (??) per assegurar-te que sempre tindràs una llista (encara que sigui buida) per recórrer amb un bucle.
  
    // Si dades o dades.llibres no existeixen, assigna un array buit []
        const llibres = dades?.llibres ?? [];
        
  També es pot encadenar per llegir propietats dins d'altres propietats sense haver de fer múltiples comprovacions if:
  const primerAutor = dades?.llibres?.[0]?.autor;
        
  */  

  if (!Array.isArray(llibres) || llibres.length === 0 || !llibres.every(llibre =>
    typeof llibre?.id === "string" && typeof llibre.edicio === "string"
  )) {
    throw new Error("El fitxer ha de contenir un array «llibres» amb identificadors i edicions.");
  }

  // Què fa la línia de sota?
  const quefa = llibres.find(e => e.llenguatge === "JavaScript").edicio;

  // findIndex() retorna -1 si cap element compleix la condició.
  const indexLlibre = llibres.findIndex(llibre => llibre.id === "04");
  const cerca = indexLlibre === -1
    ? "No s’ha trobat cap llibre amb l’identificador 04."
    : `El llibre amb l’identificador 04 és a l’índex ${indexLlibre}.`;

  const linies = [
    `Què fa: ${quefa}.`,
    cerca,
    "",

  ];

  resultat.textContent = linies.join("\n");
  resultat.hidden = false;
}


/*
Protocol detectat	    Com s'ha obert la web	                      Comportament del codi
file:	                Doble clic directe a l'arxiu .html	        Atura el fetch() per evitar errors i demana carregar el JSON manualment.
http: / https:	      Mitjançant un servidor web (local o remot)	Executa carregaDades() i llegeix llibres.json automàticament amb fetch().
*/

if (location.protocol === "file:") {
  estat.textContent = "Selecciona llibres.json per executar l’exemple.";
} else {
  carregaDades();
}
