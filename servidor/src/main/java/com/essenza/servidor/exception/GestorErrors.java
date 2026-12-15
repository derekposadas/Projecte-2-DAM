package com.essenza.servidor.exception;

import java.util.*;

import org.slf4j.*;
import org.springframework.http.*;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.HttpMediaTypeNotSupportedException;
import org.springframework.web.HttpRequestMethodNotSupportedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.resource.NoResourceFoundException;

@RestControllerAdvice
public class GestorErrors {

    private static final Logger log = LoggerFactory.getLogger(GestorErrors.class);

    // Les nostres excepcions
    @ExceptionHandler(RecursNoTrobatException.class)
    public ResponseEntity<ErrorDTO> noTrobat(RecursNoTrobatException e) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ErrorDTO(e.getCodi(), e.getMessage()));
    }

    @ExceptionHandler(DadesInvalidesException.class)
    public ResponseEntity<ErrorDTO> dadesInvalides(DadesInvalidesException e) {
        return ResponseEntity.badRequest()
                .body(new ErrorDTO(e.getCodi(), e.getMessage()));
    }

    // @Valid ha fallat: camps buits, quantitat < 1, etc.
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErrorDTO> validacio(MethodArgumentNotValidException e) {
        Map<String, String> camps = new LinkedHashMap<>();
        e.getBindingResult().getFieldErrors()
                .forEach(err -> camps.put(err.getField(), err.getDefaultMessage()));
        return ResponseEntity.badRequest()
                .body(new ErrorDTO("VALIDACIO", "Hi ha camps incorrectes", camps));
    }

    // El cos no és un JSON vàlid
    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ErrorDTO> jsonInvalid(HttpMessageNotReadableException e) {
        return ResponseEntity.badRequest()
                .body(new ErrorDTO("JSON_INVALID", "El cos de la petició no és un JSON vàlid"));
    }

    // Paràmetre de tipus incorrecte, p. ex. /api/perfums/abc
    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public ResponseEntity<ErrorDTO> tipusIncorrecte(MethodArgumentTypeMismatchException e) {
        return ResponseEntity.badRequest()
                .body(new ErrorDTO("PARAMETRE_INVALID",
                        "El paràmetre '" + e.getName() + "' té un valor incorrecte"));
    }

    // URL que no existeix
    @ExceptionHandler(NoResourceFoundException.class)
    public ResponseEntity<ErrorDTO> rutaNoTrobada(NoResourceFoundException e) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
                .body(new ErrorDTO("RUTA_NO_TROBADA", "Aquesta ruta no existeix"));
    }

    // Mètode HTTP no permès, p. ex. DELETE /api/perfums
    @ExceptionHandler(HttpRequestMethodNotSupportedException.class)
    public ResponseEntity<ErrorDTO> metodeNoPermes(HttpRequestMethodNotSupportedException e) {
        return ResponseEntity.status(HttpStatus.METHOD_NOT_ALLOWED)
                .body(new ErrorDTO("METODE_NO_PERMES", "Mètode " + e.getMethod() + " no permès"));
    }

    // Qualsevol altra cosa: error intern. No ensenyem detalls tècnics al client
    @ExceptionHandler(Exception.class)
    public ResponseEntity<ErrorDTO> errorIntern(Exception e) {
        log.error("Error no controlat", e);   // Es veu a la consola de Spring
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(new ErrorDTO("ERROR_INTERN", "S'ha produït un error al servidor"));
    }

    // Falta la capçalera Content-Type: application/json
    @ExceptionHandler(HttpMediaTypeNotSupportedException.class)
    public ResponseEntity<ErrorDTO> tipusContingut(HttpMediaTypeNotSupportedException e) {
        return ResponseEntity.status(HttpStatus.UNSUPPORTED_MEDIA_TYPE)
                .body(new ErrorDTO("TIPUS_CONTINGUT_INVALID", "El cos ha de ser JSON (Content-Type: application/json)"));
    }
}