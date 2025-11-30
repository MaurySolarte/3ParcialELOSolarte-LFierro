;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;;------------------------------------------------------------------------------
;; Contiene la lógica para registrar un abogado dentro de un 
;; consorcio ya existente. Incluye validación del consorcio,
;; captura de datos del abogado, verificación de duplicados y 
;; registro dentro del vector de abogados del consorcio.
;; Corresponde a la opción 2 del menú.

;; ----------------------------------------------------------------
;; registrar-abogado
;; Realiza el proceso completo para añadir un abogado a un 
;; consorcio:
;; - Busca el consorcio por NIT.
;; - Solicita los datos del abogado.
;; - Verifica que la tarjeta profesional no esté duplicada en 
;;   ese consorcio.
;; - Registra el abogado si hay espacio disponible.
;; ----------------------------------------------------------------

(defun registrar-abogado ()
  (format t "Ingrese el NIT del consorcio: ")
  (setq nit-buscar (read))
  
  (setq consorcio (buscar-consorcio nit-buscar))

  (if (equal consorcio 0)
      (format t "Error: No se encontro un consorcio con NIT ~a~%" nit-buscar)

      (progn
        (loop
            (format t "Ingrese la tarjeta profesional: ")
            (setq tarjeta-profesional (read))
            (when (and (numberp tarjeta-profesional) (> tarjeta-profesional 0))
                (setq duplicada nil)
                (dotimes (j (consorcio-contador-abogados consorcio))
                  (let ((ab-aux (aref (consorcio-abogados consorcio) j)))
                    (when (and (abogado-p ab-aux)
                               (equal (abogado-tarjeta-profesional ab-aux) tarjeta-profesional))
                      (setq duplicada t)
                      (return))))
                (if duplicada
                    (progn
                      (format t "Error: Ya existe un abogado con la tarjeta profesional ~a en este consorcio. Ingrese otra tarjeta.~%" tarjeta-profesional)                      
                      nil)
                    (return)))
            (format t "Error: La tarjeta profesional debe ser un numero positivo.~%")
        )

        (format t "Ingrese el nombre del abogado: ")
        (setq nombre-abogado (read))

        (loop
            (format t "Ingrese el tipo (LABORAL, FAMILIAR o PENAL): ")
            (setq tipo (string-upcase (read-line)))
            (when (or (equal tipo "LABORAL")
                      (equal tipo "FAMILIAR")
                      (equal tipo "PENAL"))
                (return))
            (format t "Error: El tipo debe ser LABORAL, FAMILIAR o PENAL.~%")
        )

        (setq nuevo-abogado (make-abogado
                                :tarjeta-profesional tarjeta-profesional
                                :nombre nombre-abogado
                                :tipo tipo))

        (if (< (consorcio-contador-abogados consorcio)
               (length (consorcio-abogados consorcio)))

            (progn
              (setf (aref (consorcio-abogados consorcio)
                          (consorcio-contador-abogados consorcio))
                    nuevo-abogado)

              (incf (consorcio-contador-abogados consorcio))

              (format t "~%Abogado registrado satisfactoriamente.~%")
              (format t "Total de abogados registrados: ~a~%"
                      (consorcio-contador-abogados consorcio))
            )

            (format t "Error: El consorcio ya tiene la cantidad maxima de 2 abogados.~%")
        )
      )
  )
)
