;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;;------------------------------------------------------------------------------
;; Implementa toda la lógica necesaria para registrar un nuevo
;; consorcio: captura de datos, validación del NIT, verificación
;; de duplicados e inserción del consorcio en el vector global.
;; Corresponde a la opción 1 del menú.

;; ----------------------------------------------------------------
;; registrar-consorcio
;; Gestiona el proceso completo de registro de un consorcio.
;; - Valida que aún haya espacio para más consorcios.
;; - Solicita los datos del consorcio.
;; - Verifica que el NIT no esté repetido.
;; - Crea el consorcio con los datos ingresados.
;; - Almacena el consorcio en el vector global.
;; ----------------------------------------------------------------
(defun registrar-consorcio ()
  
  (if (>= *contador* 2)
      (format t "Error: Ya se registraron los dos consorcios permitidos.~%")
      (progn        
        (loop
            (format t "Ingrese el NIT del nuevo consorcio: ")
            (setq nit (read))

            (if (and (numberp nit) (> nit 0))
                (progn
                  ;; Validar duplicado
                  (setq existe nil)
                  (dotimes (i (length *consorcios*))
                    (let ((c (aref *consorcios* i)))
                      (when (and (consorcio-p c)
                                 (equal (consorcio-nit c) nit))
                        (setq existe t)
                        (return))))
                  (if existe
                      (format t "Error: Ya existe un consorcio registrado con NIT ~a.~%" nit)
                      (return)))  ;; nit válido y no duplicado → salir del loop
                (format t "Error: El NIT debe ser un numero positivo mayor que 0.~%"))
        )

        (format t "Ingrese el nombre: ")
        (setq nombre (read))
        (loop
            (format t "Ingrese la modalidad (PUBLICO o PRIVADO): ")
            (setq modalidad (string-upcase (read-line)))
            (when (or (equal modalidad "PUBLICO")
                      (equal modalidad "PRIVADO"))
              (return))
            (format t "Error: La modalidad debe ser PUBLICO o PRIVADO.~%")
        )
        (setq nuevo-consorcio
              (make-consorcio
                  :nit nit
                  :nombre nombre
                  :modalidad modalidad))

        (setf (aref *consorcios* *contador*) nuevo-consorcio)
        (incf *contador*)

        (format t "Consorcio registrado correctamente con NIT ~a.~%" nit)
      )
  )
)
