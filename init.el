;; -*- mode: Emacs-Lisp -*-

;; =============================================================================
;; 1. PACKAGE MANAGEMENT (MELPA)
;; =============================================================================
(require 'package)

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu" . "https://elpa.gnu.org/packages/")))

(package-initialize)

;; Automatically install 'use-package' if it's not already installed.
(unless (package-installed-p 'use-package)
  ;; The next line is important! It refreshes the package list.
  (package-refresh-contents)
  (package-install 'use-package))

(setq use-package-always-ensure t)
(eval-when-compile (require 'use-package))


;; =============================================================================
;; 2. CORE EMACS SETTINGS
;; =============================================================================
(setq inhibit-startup-message t)
(setq confirm-kill-emacs 'yes-or-no-p)
(setq history-delete-duplicates t)
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)
(setq scroll-step 1)

;; UI elements
(global-display-line-numbers-mode t)
(setq column-number-mode t)
(set-frame-parameter (selected-frame) 'alpha '(95 95))
(add-to-list 'default-frame-alist '(alpha 95 95))

(split-window-right)
(windmove-right)


;; =============================================================================
;; 3. THEME & APPEARANCE
;; =============================================================================
(use-package doom-themes
  :config
  (setq doom-themes-enable-bold t
        doom-themes-enable-italic t)
  (load-theme 'doom-one t))


;; =============================================================================
;; 4. PYTHON DEVELOPMENT ENVIRONMENT
;; =============================================================================
(use-package conda
  :config
  (conda-env-initialize-interactive-shells))

(use-package elpy
  :config
  (elpy-enable)
  (setq elpy-rpc-virtualenv-path 'conda)
  (setq elpy-format-with 'black)
  (setq elpy-modules (delq 'elpy-module-flymake elpy-modules))
  (add-hook 'elpy-mode-hook 'flycheck-mode))

(use-package flycheck)

(use-package blacken
  :hook (python-mode . blacken-mode))


;; =============================================================================
;; 5. JUPYTER & DATA SCIENCE WORKFLOW
;; =============================================================================
(use-package jupyter
  :hook (org-mode . jupyter-org-mode)
  :config
  (setq org-babel-default-header-args:jupyter-python
        '((:kernel . "python3")
          (:session . "my-python-session"))))


;; =============================================================================
;; 6. OTHER USEFUL DATA SCIENCE PACKAGES
;; =============================================================================
(use-package magit)

(use-package projectile
  :config
  (projectile-mode +1)
  :bind (:map projectile-mode-map
              ("C-c p" . projectile-command-map)))

(use-package ess
  :mode ("\\.R\\'" . R-mode))


;; =============================================================================
;; 7. AI & COMPLETION TOOLS
;; =============================================================================
(use-package copilot
  :ensure t
  :hook (prog-mode . copilot-mode)
  :bind (("C-c C-v" . copilot-complete)
         ("C-c C-x" . copilot-accept-completion)
         :map copilot-completion-map
         ("<tab>" . copilot-accept-completion)
         ("M-<tab>" . copilot-next-completion)
         ("M-S-<tab>" . copilot-previous-completion)))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(ess projectile magit jupyter blacken flycheck elpy conda doom-themes)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )


;; to add - https://lwn.net/Articles/1001773/