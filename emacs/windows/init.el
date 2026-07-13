;; ============================================================
(setq inhibit-startup-message t)
(setq ring-bell-function 'ignore)
(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)
(set-fringe-mode 10)
(add-hook 'window-setup-hook 'toggle-frame-maximized t)
(set-face-attribute 'default nil :height 144)
(setq gc-cons-threshold (* 100 1024 1024))
(setq read-process-output-max (* 1024 1024))

;; Force Emacs to use UTF-8 by default for everything
(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)

;; Ensure new buffers default to UTF-8
(setq-default buffer-file-coding-system 'utf-8)

(setq warning-suppress-types '((websocket)))

;; ============================================================
;; MAC MODIFIER KEYS
;; ============================================================
					;(setq mac-option-modifier 'meta)
					;(setq mac-command-modifier 'super)
					;(setq mac-control-modifier 'control)
					;(setq mac-function-modifier 'hyper)

;; ============================================================
;; PACKAGE MANAGEMENT
;; ============================================================
(require 'package)
(setq package-enable-at-startup nil)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("gnu"   . "https://elpa.gnu.org/packages/") t)
(package-initialize)

(add-to-list 'load-path (expand-file-name "site-lisp/k-agenda" user-emacs-directory))
(require 'k-agenda)

;; ============================================================
;; LOAD CONFIG FILES
;; ============================================================
(load (concat (getenv "APPDATA") "/.emacs.d/config/ui-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/completion-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/search-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/org-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/ai-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/languages-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/treemacs-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/projects-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/editing-config.el"))
(load (concat (getenv "APPDATA") "/.emacs.d/config/agenda-config.el"))
;;(load (concat (getenv "APPDATA") "/.emacs.d/config/k-agenda-config.el")
(load (concat (getenv "APPDATA") "/.emacs.d/config/keybindings-config.el"))

(global-set-key (kbd "C-c K") #'k-agenda-open)
(setq k-agenda-references-dir "C:/Users/HP/Documents/Org/organizer/references/")

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(aggressive-indent company consult-projectile docker docker-compose-mode
		       dockerfile-mode duplicate-thing exec-path-from-shell
		       expand-region gcmh go-mode goto-chg gptel
		       highlight-indent-guides hungry-delete kotlin-mode
		       leuven-theme marginalia move-text multiple-cursors
		       nerd-icons-completion nerd-icons-dired orderless org-roam
		       org-roam-ui rainbow-delimiters rust-mode smartparens
		       string-inflection symbol-overlay treemacs-nerd-icons
		       treemacs-projectile undo-tree vertico
		       whitespace-cleanup-mode yasnippet-snippets)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
