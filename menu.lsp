;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;; ----------------------------------------------------------------------------
;; Su función es:
;;  - Cargar todos los módulos (opciones del menú y estructuras).
;;  - Mostrar el menú principal de forma repetitiva.
;;  - Redirigir cada opción a la función correspondiente.
;;  - Controlar la salida del programa.
;; ----------------------------------------------------------------------------

(load "crear.lsp")
(load "registrarConsorcio.lsp")
(load "registrarAbogado.lsp")
(load "buscarConsorcio.lsp")
(load "buscarAbogConsorcio.lsp")
(load "consultarAbogLaborales.lsp")

(defun menu-principal ()
    (loop
        (format t "~%=== MENU PRINCIPAL ===~%")
        (format t "IMPORTANTE: Las cadenas se ingresan SIN comillas.~%")
        (format t "1. Registrar un consorcio~%")
        (format t "2. Registrar un abogado~%")
        (format t "3. Buscar un consorcio~%")
        (format t "4. Buscar un abogado para un consorcio~%")
        (format t "5. Consultar abogados de tipo laboral~%")
        (format t "6. Salir~%")
        (format t "Seleccione una opcion: ")

        (force-output)
        (let ((opcion (read)))
            (case opcion
                (1 (registrar-consorcio))
                (2 (registrar-abogado))
                (3 (consultar-consorcio))
                (4 (buscar-abogado-consorcio))
                (5 (consultar-abogados-laborales))
                (6 (format t "~%¡Hasta luego!~%") (return))
                (t (format t "Opcion invalida.~%"))
            )
        )
    )
)

(menu-principal)
