;; -*- mode: Emacs-Lisp -*-

;; =============================================================================
;; 1. PACKAGE MANAGEMENT (MELPA)
;; =============================================================================
;; Set up package management and MELPA repositories.
;; This is the standard first step for any modern Emacs config.
(require 'package)

(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                         ("gnu" . "https://elpa.gnu.org/packages/")))

(package-initialize)

;; Automatically install 'use-package' if it's not already installed.
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

;; This line is crucial for making startup faster.
(setq use-package-always-ensure t)


;; =============================================================================
;; 2. CORE EMACS SETTINGS
;; =============================================================================
;; These are general tweaks to the Emacs user interface and behavior.

(setq inhibit-startup-message t)      ;; Hide the startup message
(setq confirm-kill-emacs 'yes-or-no-p) ;; Confirm before closing
(setq history-delete-duplicates t)     ;; Don't keep duplicate history
(setq-default indent-tabs-mode nil)     ;; Use spaces, not tabs
(setq-default tab-width 4)            ;; Set tab width to 4 spaces
(setq scroll-step 1)                    ;; Smoother, one-line scrolling

;; UI elements
(global-display-line-numbers-mode t)
(setq column-number-mode t)
(set-frame-parameter (selected-frame) 'alpha '(95 95)) ;; A bit less transparency
(add-to-list 'default-frame-alist '(alpha 95 95))

;; Start with a split window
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
;; This section configures everything you need for Python: Elpy, formatting,
;; and syntax checking.

;; This line ensures that use-package itself is loaded before your config tries to use it.
(eval-when-compile (require 'use-package))

;; Anaconda/Virtual Environment Setup
;; Make sure your 'conda' executable is in your system's PATH variable.
(use-package conda
  ;; We move the function call to :config, which runs AFTER the package is loaded.
  :config
  (conda-env-initialize-interactive-shells))

(use-package elpy
  ;; :init is not needed here. We run elpy-enable AFTER elpy is loaded.
  :config
  (elpy-enable)
  ;; Tell elpy to use conda for virtual environments
  (setq elpy-rpc-virtualenv-path 'conda)
  ;; Use black for formatting
  (setq elpy-format-with 'black)
  ;; Recommended to use flycheck instead of flymake
  (setq elpy-modules (delq 'elpy-module-flymake elpy-modules))
  (add-hook 'elpy-mode-hook 'flycheck-mode))

(use-package flycheck
  ;; No need for any special config here unless you need to override paths
  ;; and your conda environment isn't activated.
  )

(use-package blacken
  ;; This hook correctly loads blacken-mode only when you open a python file.
  :hook (python-mode . blacken-mode))


;; =============================================================================
;; 5. JUPYTER & DATA SCIENCE WORKFLOW
;; =============================================================================
;; This is the core of your data science setup, integrating Jupyter directly
;; into Emacs, especially within Org Mode for literate programming.

;; The modern way to connect to Jupyter kernels from Emacs.
(use-package jupyter
  :hook (org-mode . jupyter-org-mode)
  :config
  ;; Optional: Set the default kernel for Python in Org Mode
  (setq org-babel-default-header-args:jupyter-python
        '((:kernel . "python3")
          (:session . "my-python-session"))))

;; HOW TO USE THIS SETUP:
;; 1. Open an Org file (e.g., 'my-analysis.org').
;; 2. Create a Python source block:
;;    #+begin_src jupyter-python :results output drawer
;;      import pandas as pd
;;      import numpy as np
;;
;;      df = pd.DataFrame(np.random.rand(5, 3), columns=['A', 'B', 'C'])
;;      print(df.head())
;;    #+end_src
;;
;; 3. Press 'C-c C-c' inside the block. Emacs will ask you to start a Jupyter
;;    kernel. The results, including tables and plots, will appear in the buffer.
;;    This is an incredibly powerful way to document and run your analysis.


;; =============================================================================
;; 6. OTHER USEFUL DATA SCIENCE PACKAGES
;; =============================================================================

;; The absolute best interface for Git. Essential for reproducible research.
(use-package magit)

;; Great for managing projects.
(use-package projectile
  :init
  (projectile-mode +1)
  :bind (:map projectile-mode-map
              ("C-c p" . projectile-command-map)))

;; For R programming, if you ever use it.
(use-package ess
  :mode ("\\.R\\'" . R-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(ess magit jupyter conda which-key wc-mode use-package timu-rouge-theme sweet-theme simple-httpd quiz python-mode pyenv-mode py-autopep8 projectile material-theme markdown-preview-mode lsp-ui lsp-pyright lsp-java jedi jdee helm-lsp elpy eink-theme ein doom-themes blacken better-defaults)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
