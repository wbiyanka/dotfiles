;; ============================================================
;; GPTEL  -- buffer-native LLM client (OpenRouter backend)
;; ------------------------------------------------------------
;; Works in ANY buffer: send region/buffer, rewrite in place,
;; explain code. Unlike ECA it edits the live buffer, not files.
;;
;; API KEY: read from an environment variable rather than
;; hardcoded. Add to your shell profile (~/.zshrc):
;;     export OPENROUTER_API_KEY="sk-or-v1-..."
;; and make sure Emacs sees it (exec-path-from-shell, below).
;; ============================================================

;; Ensure GUI Emacs on macOS inherits shell env vars (so the
;; OPENROUTER_API_KEY export is visible inside Emacs).
(use-package exec-path-from-shell
	       :ensure t
	         :init
		   (setq exec-path-from-shell-variables '("PATH" "MANPATH" "OPENROUTER_API_KEY"))
		     (when (memq window-system '(mac ns x))
		           (exec-path-from-shell-initialize)))

(use-package gptel
	       :ensure t
	         :config
		   ;; --- OpenRouter backend (OpenAI-compatible API) -----------
		     (setq gptel-backend
			   	(gptel-make-openai "OpenRouter"
						   	  :host "openrouter.ai"
							  	  :endpoint "/api/v1/chat/completions"
								  	  :stream t
									  	  :key (lambda () (getenv "OPENROUTER_API_KEY"))
										  	  :models '(qwen/qwen3-coder:free                        ;; 1) default, free
												     		    nvidia/nemotron-3-ultra-550b-a55b:free       ;; 2) fallback, free
														    		    openai/gpt-oss-20b:free)))                    ;; 3) fallback, verify :free before relying on it

		       ;; --- Default model ----------------------------------------
		         (setq gptel-model 'openai/gpt-oss-20b:free)

			   ;; --- Response format: Org markup (fits your org-heavy setup)
			     (setq gptel-default-mode 'org-mode)

			       ;; --- Keybindings ------------------------------------------
			         ;; C-c RET : send region/buffer-up-to-point, insert response inline
				   ;; C-c g   : open the transient menu (model switch, options, etc.)
				     ;; C-c G   : open a dedicated chat buffer
				       :bind (("C-c RET" . gptel-send)
					      	 ("C-c l"   . gptel-menu)
						 	 ("C-c G"   . gptel)))

(provide 'ai-config)
