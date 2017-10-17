;*********************************************************************
;*
;*  FILENAME: HORIZ.LSP
;*
;*  COPYRIGHT (c) 1990 BY
;*  SIT-CONSEIL SA 
;*  Rue de la Gabelle 34
;*  1227 CAROUGE
;*  
;*********************************************************************
;*
;*  DESCRIPTION:  Rotate a view according to an horizontal reference.
;*  
;*   CREATED BY:  Claude PENY 16/02/90
;*  MODIFIED BY:  Claude PENY 14/05/90  VIEW RESTORE does not need
;*                                      a RETURN to stop.
;*                H.DURIAUX 26/01/95  la nouvelle vue est sauvee
;*                H.DURIAUX 03/09/95  Test si le plan est dans un UCS
;*		                      utilisateur
;*********************************************************************

(defun HorizErr ( Msg )
;*********************************************************************
;*
;*  Error Handler.
;*  
;*  Parameters:
;*    In: Msg:  Error message
;*
;*********************************************************************

  ; if error
  (if (/= Msg "Function cancelled")
    (princ "/nErreur: " Msg)
  ) ; if

  ; restore angle mode, layer and system mode.
  (setvar "AUNITS" SAUnit)
  (setvar "ANGBASE" SABase)
  (setvar "ANGDIR" SADir)

  (setvar "CMDECHO" SEcho)
  (setvar "BLIPMODE" SBlip)

  ; restore old error handler
  (setq *error* SError)

  (prin1)

) ; function HorizErr

(defun Original ( / SAUnit SABase SADir SEcho SBlip SError)
;*********************************************************************
;*
;*  Restores the view saved under the name "ORIGINAL".
;*  
;*  No parameters.
;*
;*********************************************************************

  ; init
  ; install new error handler
  (setq SError *error*
	*error* HorizErr)

  ; set angles to rad, trigonometric conventions
  (setq SAUnit (getvar "AUNITS"))
  (setvar "AUNITS" 3)
  (setq SABase (getvar "ANGBASE"))
  (setvar "ANGBASE" 0)
  (setq SADir (getvar "ANGDIR"))
  (setvar "ANGDIR" 0)

  ; no command echo, no blip
  (setq SEcho (getvar "CMDECHO"))
  (setvar "CMDECHO" 0)
  (setq SBlip (getvar "BLIPMODE"))
  (setvar "BLIPMODE" 0)

; restore ORIGINAL view if it exists
;
  (if (tblsearch "VIEW" "ORIGINAL")
    (progn
      (princ "Restaure la vue ")
      (command "_VIEW" "_R" "ORIGINAL")
    ) ; progn
  ) ; if

  ;     reset
  ; restore angle mode, layer and system mode.
  (setvar "AUNITS" SAUnit)
  (setvar "ANGBASE" SABase)
  (setvar "ANGDIR" SADir)

  (setvar "CMDECHO" SEcho)
  (setvar "BLIPMODE" SBlip)

  ; restore old error handler
  (setq *error* SError)

	(prin1)

)       ;       Function Original

(defun Horiz ( / SAUnit SABase SADir SEcho SBlip SError
		 Pt_A Pt_B Sucsname)
;*********************************************************************
;*
;*  Rotates a view using two points defining a line to be horizontal.
;*  
;*  No parameters.
;*
;*********************************************************************
; cherche si le plan se trouve dans un système de coordonnées Utilisateur
  (setq Sucsname (getvar "UCSNAME"))
  (if (not (= Sucsname ""))
	(progn
	(alert 
		(strcat "Le plan se trouve dans un SCU UTILISATEUR"
				"\nChanger et prendre le SCU GENERAL"
		)
	)
	(exit)
	);progn
  ) ; if

  ; init
  ; install new error handler
  (setq SError *error*
	*error* HorizErr)

  ; set angles to rad, trigonometric conventions
  (setq SAUnit (getvar "AUNITS"))
  (setvar "AUNITS" 3)
  (setq SABase (getvar "ANGBASE"))
  (setvar "ANGBASE" 0)
  (setq SADir (getvar "ANGDIR"))
  (setvar "ANGDIR" 0)

  ; no command echo, no blip
  (setq SEcho (getvar "CMDECHO"))
  (setvar "CMDECHO" 0)
  (setq SBlip (getvar "BLIPMODE"))
  (setvar "BLIPMODE" 0)


; save original view if needed
  (if (not (tblsearch "VIEW" "ORIGINAL"))
    (command "_VIEW" "_S" "ORIGINAL" nil)
  ) ; if

  ; get reference line and rotate view
  (setq Pt_A (getpoint "\nPremier point de la ligne de reference :"))
  (setq Pt_B (getpoint "\nSecond point de la ligne de reference :"))
  (command "_DVIEW" "" "_TW" (- (angle Pt_A Pt_B)) "")
  (command "_VIEW" "_S" "HORIZONTAL" nil)

  ;     reset
  ; restore angle mode, layer and system mode.
  (setvar "AUNITS" SAUnit)
  (setvar "ANGBASE" SABase)
  (setvar "ANGDIR" SADir)

  (setvar "CMDECHO" SEcho)
  (setvar "BLIPMODE" SBlip)

  ; restore old error handler
  (setq *error* SError)

	(prin1)

);Function Horiz
;*********************************************************************
;* The C: function definition.
;*********************************************************************
(defun c:Horiz	() (Horiz))
(defun c:Ori	() (Original))
(princ "\n\nHoriz chargé. Pour lancer la fonction horizontal : horiz")
(princ "\n              Pour lancer la fonction original     : ori")

(princ)
