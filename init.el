;;; init.el --- Monolithic Emacs Configuration -*- lexical-binding: t; -*- 
(setq package-enable-at-startup nil)

;; ============================================================================= 
;; 1. GARBAGE COLLECTION & PERFORMANCE OPTIMIZATION 
;; ============================================================================= 
;; Temporarily raise garbage collection thresholds for faster startup 
(setq gc-cons-threshold 100000000) 
(setq read-process-output-max (* 1024 1024)) ; 1mb 

;; Restore normal threshold after startup completes 
(add-hook 'emacs-startup-hook (lambda () (setq gc-cons-threshold 800000))) 

;; ============================================================================= 
;; 2. GIT-FRIENDLY SYSTEM CUSTOMIZATIONS 
;; ============================================================================= 
;; Save M-x customize changes to a separate file so they don't pollute Git 
(setq custom-file (expand-file-name "custom-file.el" user-emacs-directory)) 
(when (file-exists-p custom-file) (load custom-file)) 

;; ============================================================================= 
;; 3. PACKAGE MANAGER INITIALIZATION (`straight.el`) 
;; ============================================================================= 
(defvar bootstrap-version) 
(let ((bootstrap-file (expand-file-name "straight/repos/straight.el/bootstrap.el" (or (bound-and-true-p straight-base-dir) user-emacs-directory))) 
      (bootstrap-version 7)) 
  (unless (file-exists-p bootstrap-file) 
    (with-current-buffer 
        (url-retrieve-synchronously "https://githubusercontent.com" 'silent 'inhibit-cookies) 
      (goto-char (point-max)) 
      (eval-print-last-sexp))) 
  (load bootstrap-file nil 'nomessage))

;; Install and load use-package integration
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)

;; ============================================================================= 
;; 4. PACKAGE LIST LOOP (Using Straight)
;; ============================================================================= 
;; Removed 'use-package' and 'tramp' from this list since one is initialized above 
;; and the other is a core Emacs feature.
(defvar my-packages '(acp agent-shell ess evil evil-escape ivy magit markdown-mode org-journal org-modern org-superstar pdf-tools solarized-theme)) 

;; Automatically download and install all your packages
(dolist (pkg my-packages) 
  (straight-use-package pkg))

;; ============================================================================= 
;; 5. PACKAGE CONFIGURATION BLOCKS 
;; ============================================================================= 
(put 'downcase-region 'disabled nil) 
(add-to-list 'exec-path "/Users/mromano/.nvm/versions/node/v22.19.0/bin/") 

;; Global Package Modes
(ivy-mode 1) 
(evil-mode 1)
(global-org-modern-mode)
(load-theme 'solarized-dark-high-contrast t)

;; Evil Escape Settings
(use-package evil-escape
  :config
  (evil-escape-mode 1)
  (setq-default evil-escape-key-sequence "jj")
  (setq-default evil-escape-delay 0.2))

;; Org Mode Customizations (Fixed your use-package syntax)
(use-package org
  :defer t
  :hook ((org-mode . org-superstar-mode)
         (org-mode . evil-mode)))

;; PDF Tools Settings
(use-package pdf-tools
  :config
  (pdf-tools-install))

;; Built-in Tramp Configuration
(use-package tramp
  :defer t)

(use-package projectile
  :defer t)

;; ============================================================================= 
;; 6. CLEAN UP TRANSIENT UI FLUFF 
;; ============================================================================= 
(setq inhibit-startup-screen t 
      inhibit-startup-message t
      inhibit-default-init nil 
      initial-buffer-choice t) 

(tool-bar-mode -1) 
(menu-bar-mode -1) 
(scroll-bar-mode -1)
