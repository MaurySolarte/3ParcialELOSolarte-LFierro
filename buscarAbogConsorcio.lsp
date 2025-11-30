;; Integrantes:
;; Oscar Mauricio Solarte Rosales
;; Luis Eduardo Fierro Ortiz
;;------------------------------------------------------------------------------
;; Implementa la lógica necesaria para encontrar un abogado dentro
;; de un consorcio específico usando el NIT y la tarjeta profesional.
;; Corresponde a la opción 4 del menú.

;; ----------------------------------------------------------------
;; buscar-abogado-consorcio
;; Controla el proceso completo:
;; - Solicita el NIT del consorcio y lo busca.
;; - Solicita la tarjeta profesional del abogado.
;; - Busca dentro del vector de abogados de ese consorcio.
;; - Muestra los datos del abogado si se encuentra.
;; ----------------------------------------------------------------
(defun buscar-abogado-consorcio ()
  (format t "Ingrese el NIT del consorcio: ")
  (setq nit-consorcio (read))

  (setq consorcio (buscar-consorcio nit-consorcio))

  (if (equal consorcio 0)
      (format t "Error: No existe consorcio con NIT ~a~%" nit-consorcio)

      (progn
        (if (= (consorcio-contador-abogados consorcio) 0)
            (format t "El consorcio existe pero no tiene abogados registrados.~%")

            (progn
              (format t "Ingrese la tarjeta profesional: ")
              (setq tar (read))

              (setq encontrado nil)

              (dotimes (i (consorcio-contador-abogados consorcio))
                (let ((ab (aref (consorcio-abogados consorcio) i)))
                  (when (equal (abogado-tarjeta-profesional ab) tar)
                    (setq encontrado ab)
                    (return)
                  )
                ))

              (if encontrado
                  (progn
                    (format t "~%=== DATOS DEL ABOGADO ===~%")
                    (format t "Tarjeta profesional: ~a~%"
                            (abogado-tarjeta-profesional encontrado))
                    (format t "Nombre: ~a~%" (abogado-nombre encontrado))
                    (format t "Tipo: ~a~%" (abogado-tipo encontrado))
                  )

                  (format t "Error: No existe abogado con tarjeta profesional ~a en este consorcio.~%" tar)
              )
            )
        )
      )
  )
)
