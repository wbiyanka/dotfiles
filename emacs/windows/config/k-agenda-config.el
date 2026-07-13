;; ============================================================
;; K-AGENDA -- web dashboard for org-agenda (your own project)
;; ------------------------------------------------------------
;; https://github.com/rukmaldias/K-Agenda  (local, not on MELPA)
;;
;; Source lives at ~/Projects/K-Agenda -- pointed at directly
;; (not copied into site-lisp) since it's under active development.
;;
;; SETUP (one-time, in a terminal):
;;   cd ~/Projects/K-Agenda/web && npm install && npm run build
;;   (re-run `npm run build` after any change to web/)
;;
;; USAGE:
;;   M-x k-agenda-mode   -- starts the servers + live-sync hooks
;;   M-x k-agenda-open   -- ensures k-agenda-mode is on, opens browser
;;   M-x k-agenda-refresh -- force an immediate re-push to the browser
;;
;; SAFETY:
;;   Read-only in this version -- it will never write back to your
;;   org files. Reuses org-agenda-files automatically, same as
;;   org-hyperscheduler above -- no separate file list to maintain.
;; ============================================================

(add-to-list 'load-path "~/Projects/K-Agenda")

(if (locate-library "k-agenda")
    (progn
      (require 'k-agenda)

      ;; --- Ports (bump these if you ever run org-roam-ui too) ---
      ;; (setq k-agenda-http-port 35920)
      ;; (setq k-agenda-ws-port 35921)

      ;; --- Don't auto-open a browser tab on every Emacs start ---
      (setq k-agenda-open-on-start nil)

      (global-set-key (kbd "C-c K") #'k-agenda-open))
  (message "k-agenda not found -- check ~/Projects/K-Agenda exists and web/out/ has been built"))

(provide 'k-agenda-config)
