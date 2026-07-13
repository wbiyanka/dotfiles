;; ============================================================
;; AGENDA CUSTOM COMMANDS
;; ------------------------------------------------------------
;; Load this AFTER org-config.el. org-config.el must NOT also set
;; org-agenda-custom-commands (that definition was removed there).
;;
;;   C-c a d  -> Daily Agenda   (compact: Today / Next / Waiting)
;;   C-c a A  -> My Agenda      (full block view, 5 sections)
;;   C-c a a  -> built-in week agenda (no longer shadowed)
;;
;; Views read live from every file in org-agenda-files
;; (inbox / learning / work / projects/ folder).
;;
;; PROJECT MODEL: one file per project, all living in
;;   C:/Users/HP/Documents/Org/organizer/projects/
;; Each file has ONE top-level heading (the project) with child
;; TODOs under it:
;;     # projects/project_x.org
;;     * Project X Board
;;     ** TODO some task
;; A project is detected as: any level-1 heading with >=1 child
;; TODO, in any file inside the projects/ folder. Adding a new
;; project = adding a new .org file there. NO config edits needed.
;; ============================================================

;; ------------------------------------------------------------
;; C-c a opens the agenda dispatcher
;; ------------------------------------------------------------
(global-set-key (kbd "C-c a") #'org-agenda)

;; ------------------------------------------------------------
;; Where project files live (single source of truth for the
;; blocks below).
;; ------------------------------------------------------------
(defvar my/org-projects-dir "C:/Users/HP/Documents/Org/organizer/projects/"
  "Directory containing one .org file per project.")

;; ------------------------------------------------------------
;; Project detection: level-1 heading with >=1 child TODO.
;; ------------------------------------------------------------
(defun my/has-child-todo-p ()
  "Return non-nil if the heading at point has at least one child
heading (any depth within its subtree) carrying a TODO keyword."
  (save-excursion
    (org-back-to-heading t)
    (let* ((subtree-end (save-excursion (org-end-of-subtree t)))
           (found nil))
      (forward-line 1)
      (while (and (not found) (< (point) subtree-end))
        (when (looking-at org-complex-heading-regexp)
          (let ((kw (match-string 2)))
            (when (and kw (member kw org-todo-keywords-1))
              (setq found t))))
        (forward-line 1))
      found)))

(defun my/skip-non-projects ()
  "For the Active Projects block: keep only top-level headings
that have child TODOs; skip everything else."
  (save-excursion
    (org-back-to-heading t)
    (if (and (= (org-current-level) 1)        ;; top-level heading
             (my/has-child-todo-p))           ;; has child TODOs
        nil                                   ;; keep it
      (org-end-of-subtree t))))               ;; skip this subtree

;; ------------------------------------------------------------
;; Agenda color coding: deadlines red, scheduled blue
;; ------------------------------------------------------------
(with-eval-after-load 'org
  (set-face-attribute 'org-warning nil
                      :foreground "#e06c75" :weight 'bold)
  (set-face-attribute 'org-upcoming-deadline nil
                      :foreground "#e06c75")
  (set-face-attribute 'org-scheduled nil
                      :foreground "#61afef")
  (set-face-attribute 'org-scheduled-today nil
                      :foreground "#61afef" :weight 'bold)
  (set-face-attribute 'org-agenda-date nil :height 1.1)
  (set-face-attribute 'org-agenda-date-today nil :height 1.1 :weight 'bold)
  (set-face-attribute 'org-agenda-date-weekend nil :height 1.1))

;; ------------------------------------------------------------
;; Custom commands
;; ------------------------------------------------------------
(setq org-agenda-custom-commands
      `(;; ==========================================================
        ;; "d"  Daily Agenda  -- quick compact glance
        ;; ==========================================================
        ("d" "Daily Agenda"
         ((agenda "" ((org-agenda-span 'day)
                      (org-agenda-overriding-header "Today")))
          (todo "NEXT" ((org-agenda-overriding-header "Next Actions")))
          (todo "WAITING" ((org-agenda-overriding-header "Waiting On")))))

        ;; ==========================================================
        ;; "A"  My Agenda  -- full block view (cachestocaches layout)
        ;; ==========================================================
        ("A" "My Agenda"
         (;; --- 1. Today's Schedule -----------------------------
          (agenda ""
                  ((org-agenda-overriding-header "☝ Today's Schedule:")
                   (org-agenda-span 'day)
                   (org-agenda-start-day "+0d")
                   (org-agenda-todo-ignore-deadlines nil)))

          ;; --- 2. Next Tasks -----------------------------------
          (todo "NEXT"
                ((org-agenda-overriding-header "☞ Next Tasks:")
                 (org-agenda-prefix-format "  %-12:c ")))

          ;; --- 3. Week at a Glance -----------------------------
          (agenda ""
                  ((org-agenda-overriding-header "❍ Week at a Glance:")
                   (org-agenda-span 'week)
                   (org-agenda-start-on-weekday 0)   ;; 0 = Sunday
                   (org-agenda-start-day "-0d")
                   (org-agenda-time-grid nil)))

          ;; --- 4. Active Projects ------------------------------
          ;;     Scans EVERY .org file in the projects/ folder;
          ;;     keeps level-1 headings that have child TODOs.
          ;;     New project file = auto-detected, no config edit.
          (tags "LEVEL=1"
                ((org-agenda-overriding-header "☀ Active Projects:")
                 (org-agenda-skip-function 'my/skip-non-projects)
                 (org-agenda-files (list my/org-projects-dir))
                 (org-agenda-prefix-format "  %-12:c ")))

          ;; --- 5. Remaining Project Tasks (leaf tasks) ---------
          ;;     Undated open tasks across all project files.
          ;;     %-12:c now shows each project's filename as the
          ;;     category (project_x:, crypto_ai:, ...), so tasks
          ;;     are attributable at a glance.
          (alltodo ""
                   ((org-agenda-overriding-header "Remaining Project Tasks:")
                    (org-agenda-files (list my/org-projects-dir))
                    (org-agenda-skip-function
                     '(org-agenda-skip-entry-if 'scheduled 'deadline))
                    (org-agenda-prefix-format "  %-12:c "))))

         ;; view-wide settings applied to all blocks
         ((org-agenda-block-separator ?━) ;; ┉ ━
          (org-agenda-compact-blocks nil)))))

(provide 'agenda-config)
