;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;;------------------------------------------------------------------------------
;; Implementa la funcionalidad para consultar un consorcio por su
;; NIT. Incluye funciones de búsqueda e impresión de resultados. 
;; No modifica datos; solo realiza consultas.
;; Corresponde a la opción 3 del menú.

;; ----------------------------------------------------------------
;; buscar-consorcio
;; Busca dentro del vector global un consorcio cuyo NIT coincida
;; con el ingresado. Retorna el consorcio encontrado o 0 si no existe.
;; ----------------------------------------------------------------
(defun buscar-consorcio (nit)
  (setq encontrado 0)
  (dotimes (i (length *consorcios*) encontrado)
    (setq actual (aref *consorcios* i))
    (when (and (consorcio-p actual)
               (equal (consorcio-nit actual) nit))
      (setq encontrado actual)
      (return encontrado)
    )
  )
)

;; ----------------------------------------------------------------
;; mostrar-datos-consorcio
;; Imprime todos los datos relevantes del consorcio encontrado,
;; incluyendo su NIT, nombre, modalidad y número de abogados.
;; ----------------------------------------------------------------
(defun mostrar-datos-consorcio (consorcio)
  (format t "~%=== DATOS DEL CONSORCIO ===~%")
  (format t "NIT: ~a~%" (consorcio-nit consorcio))
  (format t "Nombre: ~a~%" (consorcio-nombre consorcio))
  (format t "Modalidad: ~a~%" (consorcio-modalidad consorcio))
  (format t "Cantidad de abogados registrados: ~a~%"
          (consorcio-contador-abogados consorcio))
)

;; ----------------------------------------------------------------
;; consultar-consorcio
;; Controla el proceso de consulta:
;; solicita el NIT al usuario, realiza la búsqueda y muestra la
;; información si el consorcio existe.
;; ----------------------------------------------------------------
(defun consultar-consorcio ()
    (format t "Ingrese el NIT del consorcio a consultar: ")
    (setq nit-consultar (read))
    
    (setq consorcio (buscar-consorcio nit-consultar))
    
    (if (equal consorcio 0)
        (format t "Error: No se encontró un consorcio con NIT ~a~%" nit-consultar)
        (mostrar-datos-consorcio consorcio)
    )
)
