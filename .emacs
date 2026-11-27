;;; .emacs --- Example config -*- lexical-binding: t; -*-

;;; Commentary:
;;
;; This is an example config for Emacs 31.1 or newer
;;
;; Purpose:
;;   Portable emacs config thats configured with some convenience
;;   features (usually hidden deep in emacs configs) out of the box.
;;   Its decently documented so you can edit the config to your liking
;;
;; Usage:
;; - Install Emacs >= 31.1
;; - Save this file as ~/.emacs | ~/.emacs.d/init.el | ~/.config/emacs/init.el
;; - (Optional) Edit this file to your liking
;; - (Optional) Create emacs.d/user.el for personal tweaks
;;              / language specific configs
;; - Restart emacs or run M-x load-file <path-to-this-file> to load config
;; - Enjoy
;;
;; Keybinds:
;; M-x       :: run command
;; C-c ...   :: user command
;; C-c C-... :: mode command
;; C-x C-f   :: open file
;; C-x M-f   :: recent files
;; C-x C-s   :: save file
;; C-c m     :: magit
;; C-x C-c   :: exit emacs
;; C-c h     :: hide/show block
;;
;; C-x <arrow>   :: switch window
;; C-x C-<arrow> :: switch buffer
;;
;; M-w || C-x   :: copy
;; C-w || C-c   :: cut
;; C-y || C-v   :: paste
;; M-y          :: paste menu
;; C-/ || C-z   :: undo
;; M-/ || C-S-z :: redo
;;
;; C-c C-c :: comment region
;; C-c C-u :: uncomment region
;; M-;     :: comment dwim ('do what I mean' smart button)
;;
;; M-s c :: jump to word
;; M-e   :: syntax tree expand
;; M-a   :: syntax tree contract
;; C-c r :: rename symbol
;; C-c a :: code actions
;; M-n   :: goto next error
;; M-p   :: goto prev error
;; C-c f :: show buffer diagnostics
;;
;; C-x W   :: show whitespaces
;; C-X C-W :: clean up whitespaces
;;
;; C-S-<down>     :: add cursor to next selected
;; C-S-<up>       :: add cursor to prev selected
;; C-c C-S-<down> :: add cursor to all selected
;;
;; C-h C-q :: quick help
;; C-h m   :: help for mode
;; C-h f   :: describe function
;; C-h v   :: describe variable
;; C-h c   :: describe key
;;
;; C-x 0   :: kill window
;; C-x 1   :: kill other windows
;; C-x 2   :: split window below
;; C-x 3   :: split window to the right
;; C-x 5 0 :: kill frame
;; C-x 5 1 :: kill other frames
;; C-x 5 2 :: new frame
;; C-x 5 0 :: kill tab
;; C-x 5 1 :: kill other tabs
;; C-x 5 2 :: new tab
;;
;; C-x b   :: switch buffer
;; C-x k   :: kill buffer
;; C-x C-b :: Ibuffer (sort of like a task manager for emacs)
;;
;; Additional notes:
;;   On windows Id recommend downloading microsoft.coreutils with winget as
;;   well as setting $HOME to %userprofile% otherwise your $HOME
;;   in emacs will be %appdata%
;;
;; Contributions:
;;   Fork this repository, make changes, submit a pull request.
;;   Please keep the repository single-file, under 80 columns
;;   Add new packages with `use-package'
;;   For bugs and suggestions, open an issue.

;;; License:
;; SPDX-License-Identifier: MIT
;; ============================
;; Copyright (c) 2026 Ixxafel
;;
;; Permission is hereby granted, free of charge, to any person obtaining a copy
;; of this source file (the "Materials"), to deal in the Materials without
;; restriction, including without limitation the rights to use, copy, modify,
;; merge, publish, distribute, sublicense, and/or sell copies of the Materials,
;; and to permit persons to whom the Materials is furnished to do so, subject
;; to the following conditions:
;;
;; The above copyright notice and this permission notice shall be included in
;; all copies or substantial portions of the Materials.
;;
;; THE MATERIALS ARE PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
;; AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
;; LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
;; FROM, OUT OF OR IN CONNECTION WITH THE MATERIALS OR THE USE OR OTHER DEALINGS
;; IN THE MATERIALS.

;;; Code:

;; Check version
(when (version< emacs-version "31.1")
  (error "This config needs Emacs >= 31.1"))

;; Increase the GC limit to increase performance
(setq gc-cons-threshold (expt 2 33)) ;; 8GB
(setq read-process-output-max (expt 2 20)) ;; 1MB

;; Keep variables that emacs changes in a seperate file
(setq custom-file (concat user-emacs-directory "custom.el"))

;; Inhibit the missing lexical binding warning
(setq inhibit-cookies '(lexical-binding))


;;; === Packages ===
;; Import the 'package library
(require 'package)

;; Add https://melpa.org to package archives
;; Note: If package-archives breaks and doesnt load melpa its
;; because emacs chached its value as not containing it and you need to
;; reset it somehow.
(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://melpa.org/packages/"))
      package-archive-priorities
      '(("melpa"  . 30)
        ("nongnu" . 20)
        ("gnu"    . 10)))

;; Enable verbose logging when in debug mode
(when init-file-debug
  (setq use-package-verbose t
        use-package-expand-minimally nil
        use-package-compute-statistics t
        debug-on-error t))

;; Make package definition in this file get indexed
(defvar use-package-enable-imenu-support t)


(package-initialize)


;;; === Libraries ===
;; Libraries used, Id reccomend checking their documentation
(use-package dash :ensure t)
(use-package llama :ensure t)
(use-package s :ensure t)


;;; === Interface ===
(use-package doom-themes
  ;; Nicer theme
  :ensure t
  :init (load-theme 'doom-one t))

(use-package doom-modeline
  ;; Easier to parse modeline (bottom line with file info)
  ;; :enable nil ;; uncomment line to disable
  :ensure t
  :custom (
           ;; comment out to enable icons in the modeline
           ;; needs special fonts
           (doom-modeline-icon nil))
  :init (doom-modeline-mode +1))

(use-package tab-bar
  ;; Tab bar activated with C-x t ...
  :custom ((tab-bar-show 1)
           ;; you can press M-<number> to change tabs
           (tab-bar-select-tab-modifiers '(meta)))
  :hook after-init)

(use-package hideshow
  ;; Hide/Show blocks of code
  :custom ((hs-show-indicators t)
           (hs-display-lines-hidden t))
  :bind ("C-c h" . hs-cycle)
  :hook (prog-mode . hs-minor-mode))

(use-package display-line-numbers :hook prog-mode)
;; highlight the current line
(use-package hl-line :hook (after-init . global-hl-line-mode))
;; keybind hints at the bottom of the frame (OS window)
(use-package which-key :hook after-init)


;;; === Editing ===
(use-package avy
  ;; Jump to a character in the current buffer
  :ensure t
  :bind ("M-s c" . avy-goto-char))

(use-package expreg
  ;; Expand and contract selection basedon the current syntax tree
  :ensure t
  :bind (("M-e" . expreg-expand)
         ("M-a" . expreg-contract)))

(use-package undo-tree
  ;; More robust undo system
  ;; View undo history with C-x u
  :ensure t
  :custom ((undo-tree-enable-undo-in-region t)
           (undo-tree-visualizer-diff t)
           (undo-tree-visualizer-timestamps t)
           (undo-tree-auto-save-history t))

  ;; You can comment this out if you figure out how to redo noramlly
  ;; or you intend to only use C-z/C-S-z to undo/redo
  :bind ("M-/" . undo-tree-redo)

  :hook (after-init . global-undo-tree-mode))

(use-package whitespace
  ;; Show invisible characters and clean them up on save
  :custom (whitespace-line-column 80)
  :bind (("C-x W" . whitespace-mode) ;; Show invisible characters
         ("C-x C-W" . whitespace-cleanup))
  :hook (before-save . whitespace-cleanup))

(use-package multiple-cursors
  ;; Edit with multiple cursors at once
  ;; Select a a word and press C-S-<down> to add a cursor to
  ;; the next occurence of that word
  ;; and C-S-<up> to add a cursor to the previous occurence of that word
  :ensure t
  :bind (("C-S-<down>"     . 'mc/mark-next-like-this)
         ("C-S-<up>"       . 'mc/mark-previous-like-this)
         ("C-c C-S-<down>" . 'mc/mark-all-like-this)
         ("C-\""           . 'mc/skip-to-next-like-this)
         ("C-:"            . 'mc/skip-to-previous-like-this)))


;;; === Completion ===
(use-package corfu
  ;; Show completion suggestions in a popup menu
  :ensure t
  :custom ((corfu-cycle t)
           (corfu-preselect 'prompt)
           (corfu-auto t)
           (corfu-auto-delay 0.2)
           (corfu-auto-trigger ".")
           (corfu-quit-no-match 'separator)
           (corfu-on-exact-match 'show))

  ;; Configured to use TAB to cycle through suggestions
  ;; and RET to select a suggestion
  ;; comment out the :bind section to use arrow keys
  :bind (:map corfu-map
              ("TAB"      . corfu-next)
              ([tab]      . corfu-next)
              ("S-TAB"    . corfu-previous)
              ([backtab]  . corfu-previous)
              ("<escape>" . corfu-quit))

  ;; show documentation for the selected completion candidate in a popup
  :init (corfu-popupinfo-mode)

  :hook (after-init . global-corfu-mode))

(use-package completion
  ;; Minibuffer completion settings
  :custom ((completions-format 'vertical)
           (completions-group t)
           (completion-show-help nil)
           (completions-max-height 15)
           (completion-styles '(flex basic))
           (completions-sort 'historical)
           (completion-ignore-case t)
           (read-buffer-completion-ignore-case t)
           (read-file-name-completion-ignore-case t)

           ;; make minibuffer completion more modern and easier to use
           (completion-eager-display t)
           (completion-eager-update t)
           (minibuffer-visible-completions 'up-down)
           (tab-always-indent 'complete)
           (text-mode-ispell-word-completion nil)
           (read-extended-command-predicate
            #'command-completion-default-include-p)
           (minibuffer-completion-auto-choose t))

  :preface
  ;; Minibuffer completion functions to make file completion work more like IDO
  (defun ix-file-complete-dwim ()
    "Complete only if a file is selected.
Otherwise inserts the directory into the minibuffer.
Complete hack."
    (interactive)
    (if (not (completion--selected-candidate))
        (minibuffer-choose-completion)
      (if (string-search
           "/"
           (completion--selected-candidate))
          (minibuffer-choose-completion)
        (minibuffer-complete-and-exit))))

  (defun ix-delete-backwards-until (str)
    "What is says on the can.
Delets all characters backwards until it reaches `str'.
Skips the first character."
    (interactive)
    (set-mark (point))
    (backward-char)
    (search-backward str)
    (forward-char)
    (delete-active-region))

  :bind (:map minibuffer-visible-completions-up-down-map
              ;; Make completions easier to navigate with TAB and
              ;; Shift-TAB and more intuitive
              ("TAB"           . minibuffer-next-completion)
              ("<backtab>"     . minibuffer-previous-completion)
              ("C-g"           . minibuffer-keyboard-quit)

              ;; Make file completion more like IDO
              :map minibuffer-local-filename-completion-map
              ("DEL"           . (lambda () (interactive)
                                   (if (= (char-before) ?/)
                                       (ix-delete-backwards-until "/")
                                     (backward-delete-char 1))))
              ("C-DEL"         . backward-delete-char)
              ("C-<backspace>" . backward-delete-char)
              ("RET"           . ix-file-complete-dwim)
              ("C-RET"         . exit-minibuffer)
              ("C-<return>"    . exit-minibuffer)

              ;; C-RET gets highjacked by cua-mode so you can use M-RET instead
              ("M-RET"         . exit-minibuffer)
              ("M-<return>"    . exit-minibuffer))

  ;; Make minibuffer complete default valuses more intelligently
  :hook (after-init . minibuffer-electric-default-mode))

(use-package marginalia
  ;; Show extra information about completion
  ;; candidates in the completion window
  :ensure t
  :hook after-init)


;;; === LSP ===
(use-package eglot
  ;; Language Server Protocol client for Emacs
  :custom ((eglot-extend-to-xref t)
           (eglot-autoshutdown t))

  :config
  ;; Enable LSP snippets
  (setq-default eglot-workspace-configuration
                '(:completions
                  (:completeFunctionCalls t)))

  ;; LSP actions keybinds feel free to change
  :bind (("C-c r" . eglot-rename)
         ("C-c a" . eglot-code-actions))
  :hook (prog-mode . eglot-ensure))

(use-package yasnippet
  ;; Needed for LSP snippets
  :ensure t
  :hook (after-init . yas-global-mode))

(use-package mason
  ;; Download language servers from emacs
  :if nil ;; comment line enable
  :ensure t
  :config
  (--each '("clangd") ;; add servers to download automatically
    (ignore-error (mason-install it)))
  :hook (after-init . mason-ensure))


;;; === Tree-sitter ===
(use-package treesit
  ;; Treesiter support for syntax highlighting and parsingf
  :custom ((treesit-font-lock-level 4)
           (treesit-enabled-modes t)
           (treesit-auto-install-grammag t)))


;;; === Syntax checking ===
(use-package flymake
  ;; Syntax checking, should get automatically enabled by eglot
  :custom ((flymake-start-on-flymake-mode t)
           (flymake-show-diagnostics-at-end-of-line t))
  :bind (("M-n" . flymake-goto-next-error)
         ("M-p" . flymake-goto-prev-error)))


;;; === Version control ===
(use-package magit
  ;; Git client
  :ensure t
  )


;;; === Dired ===
(use-package dired
  ;; File manager
  :custom ((dired-listing-switches "-Alh")
           (dired-kill-when-opening-new-dired-buffer t)
           (dired-recursive-copies 'always)
           (dired-create-destination-dirs 'ask)
           (dired-hide-details-preserved-columns '(3 5 6)))

  ;; Hide some details by default, you can toggle with the "(" key
  )


;;; === Misc ===
(use-package format-all
  ;; Format code in any language, use M-x fmt to format
  ;; the current buffer or region
  :ensure t
  :commands (format-all-region-or-buffer))

(use-package consult
  ;; Live previews of search results and other things
  :ensure t
  :custom ((register-preview-default 0.5)
           (xref-show-xrefs-function #'consult-xref)
           (xfer-show-definition-function #'consult-xref))
  :config (advice-add #'register-preview
                      :override #'consult-register-window)
  :bind (;; Search buffers
         ("C-x M-:" . consult-complex-command)
         ("C-x b"   . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x 5 b" . consult-buffer-other-frame)
         ("C-x t b" . consult-buffer-other-tab)
         ("C-x r b" . consult-bookmark)
         ("C-x p b" . consult-project-buffer)

         ;; Goto
         ("M-g e"   . consult-compile-error)
         ("M-g M-g" . consult-grep) ;; needs grep installed
         ("M-g r"   . consult-grep-match)
         ("M-g M-f" . consult-focus-lines)
         ("M-g l"   . consult-line)
         ("M-g f"   . consult-flymake)
         ("M-g g"   . consult-goto-line)
         ("M-g o"   . consult-outline)
         ("M-g m"   . consult-mark)
         ("M-g k"   . consult-global-mark)
         ("M-g i"   . consult-imenu)
         ("M-g I"   . consult-imenu-multi)))

(use-package ibuffer
  ;; New buffer list with more features, replaces the default buffer-list
  :custom ((ibuffer-use-other-window t)
           (ibuffer-human-readable-size t)
           (ibuffer-use-header-line 'title))
  :bind ("C-x C-b" . ibuffer))

(use-package isearch
  ;; Incremental search, this enables live count of matches
  :init (setq-default isearch-lazy-count t))

(use-package windmove
  ;; Move between windows with C-x <arrow>
  :custom (windmove-wrap-around t)
  :bind (("C-x <left>"  . windmove-left)
         ("C-x <right>" . windmove-right)
         ("C-x <up>"    . windmove-up)
         ("C-x <down>"  . windmove-down)))

(use-package imenu
  ;; Tag list of functions and variables in the current buffer,
  ;; can be used to jump to them
  :custom (imenu-auto-rescan t)

  ;; Add imenu to the menu bar if it is available
  :hook (imenu-mode . (## if imenu--index-alist
                          (imenu-add-menubar-index))))

(use-package tmm
  ;; Access the menu bar with M-` and then navigate with the arrow keys
  :defer t
  :custom ((tmm-completion-prompt nil)
           (tmm-mid-prompt " | ")))

(use-package mouse
  ;; Mouse settings, eanbles drag and drop
  :custom ((mouse-1-double-click-prefer-symbols t)
           (mouse-drag-and-drop-region 'control)
           (mouse-drag-and-drop-region-cross-program t))
  :init (context-menu-mode +1))

(use-package emacs
  ;; Miscellaneous configs
  :custom ((frame-background-mode 'dark)

           ;; uncomment to remove the startup screen
           ;; (inhibit-startup-message t)

           ;; uncomment to inhibit the scratch buffer message
           ;; (initial-scratch-message "")

           ;; remove the need to type out yes/no
           (use-short-answers t)

           ;; additional syntax highlighting
           (font-lock-maximum-decoration t)

           ;; additonal sytax highlighting for elisp
           (elisp-fontify-semantically t)

           ;; when killing a buffer also quit its window
           (kill-buffer-quit-windows t)

           ;; Automatically indent after pasting and before saving
           (electric-indent-actions '(yank before-save))

           ;; prevent minibuffer from exploding on the screen
           (max-mini-window-height 10)

           (ring-bell-function 'ignore) ;; suppress the bell
           (split-window-preferred-direction 'vertical)

           ;; Settings::Scrolling
           (scroll-margin 3)
           (scroll-step 3)
           (scroll-conservatively 100)
           (scroll-preserve-screen-position nil)
           (fast-but-imprecise-scrolling nil)
           (inhibit-compacting-font-caches t)
           (redisplay-dont-pause t)
           (jit-lock-defer-time 0)

           ;; Settings::Mouse
           (mouse-wheel-scroll-amount '(3))
           (mouse-wheel-progressive-speed nil))

  :bind (("M-SPC"        . exchange-point-and-mark)
         ("<wheel-up>"   . scroll-down-line)
         ("<wheel-down>" . scroll-up-line)
         ("C-c R"        . query-replace-regexp)
         ("C-x M-f"      . recentf)
         ("C-c C-c"      . comment-region)
         ("C-c C-u"      . uncomment-region)
         ;; Thease 2 are normally reversed for whatever reason
         ("C-x >"        . scroll-left)
         ("C-x <"        . scroll-right))

  :hook (after-init
         . (lambda ()

             ;; Comment this out to disable common user access keybinds
             ;; C-/ M-/ to undo/redo
             ;; M-w, C-w, C-y to copy, cut, paste
             (cua-mode +1)

             ;; Some very basic IDE features
             (delete-selection-mode +1)
             (electric-pair-mode +1)
             (electric-indent-mode +1)
             (column-number-mode +1)

             ;; Save recent files
             (recentf-mode +1)

             ;; Autonatically suggest packages for unknown languages
             (package-autosuggest-mode +1)))

  :init
  ;; UI
  ;; in a conditon coz `tool-bar-mode' doesnt exist in emacs-nox
  (if (display-graphic-p)
      (progn
        ;; (scroll-bar-mode -1) ;; uncomment to disable scrollbar
        (tool-bar-mode -1) ;; comment out to enable toolbar
        ))

  ;; Nicer defaults
  (setq-default fill-column 80
                truncate-lines t
                indent-tabs-mode nil
                tab-width 4))

;; Load user configuration file
;; put your language configurations here
;; should be $HOME/.emacs.d/user.el or $HOME/.config/emacs/user.el
(let ((user-config (concat user-emacs-directory "user.el")))
  (when (file-exists-p user-config)
    (load user-config)))

;; Load the custom file
(when (file-exists-p custom-file)
  (load custom-file))

;; Show message when config loads successfully
(message "===== Config loaded =====")

;;; .emacs ends here
