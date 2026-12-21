;; NOTE: This file is generated from ~/.config/doom/README.org
;;       Do not edit directly and modify the org file and tangle in emacs

;;; -*- lexical-binding: t; -*-

(require 'recentf)
(require 'subr-x)
(require 'cl-lib)

(recentf-mode 1)

(defun my-open-latest-recent-file ()
  "Open the first existing file from `recentf-list` at startup."
  (when-let ((file (cl-find-if #'file-exists-p recentf-list)))
    (find-file file)))

(setq initial-buffer-choice #'my-open-latest-recent-file)

(setq select-enable-clipboard t)
(setq select-enable-primary t)

(after! evil
  (define-key evil-normal-state-map "U" 'undo-redo))

(map! :leader
      :desc "Unbind SPC SPC" "SPC" nil
      :desc "Switch to another buffer" "," #'counsel-switch-buffer
      :desc "Scratch buffer" "[" (cmd! (find-file "~/.config/doom/scratch.org"))
      (:prefix ("SPC" . "Personal Bindings")
        :desc "Ghostel, ghosttty for emacs"      "SPC" #'ghostel
        :desc "Run aandelen elisp script"        "a" (lambda () (interactive) (load-file "~/stack/Documenten/Aandelen/aandelen.el"))
        :desc "Beach mode/dark mode toggle"      "b" #'my-beach-or-dark-theme-switch
        :desc "Calculate in prose at point"      "c" #'my-calculate-prose-at-point
        (:prefix ("d" . "Distraction free")
            :desc "Toggle distraction free"      "d" #'my-distractionfree-toggle
            :desc "Transparency togglee"         "t" #'my-transparency-toggle
            :desc "Modeline toggle"              "m" #'my-modeline-toggle
            :desc "Line numbers toggle"          "l" #'my-line-numbers-toggle
            :desc "Column width toggle"          "c" #'my-column-width-toggle)
        (:prefix ("e" . "Excel table stuff")
            :desc "At point org tbl to exl"      "a" #'my-export-org-table-to-system-clipboard
            :desc "Clipb.: org to excel"         "e" #'my-convert-comma-to-tab-in-clipboard
            :desc "Clipb.: excel to org"         "o" #'my-convert-tabs-to-org-table-in-clipboard)
        (:prefix ("f" . "Financial stuff")
            :desc "Show my capital"              "c" #'my-asset-allocation-in-time)
        :desc "Toggle hacking mode"              "h" #'my-toggle-hacking-layout
        (:prefix ("i" . "insert special characters")
            :desc "Switch input method"                     "s" #'toggle-input-method
            :desc "Insert my key words"                   "n" #'my-insert-characters-and-text)
        :desc "Watch images via org links"       "l" #'my-generate-org-links-to-pictures-subdir
        :desc "Reload Doom: doom/reload"         "r" #'doom/reload
        (:prefix ("o" . "org mode")
            :desc "Fold all"                     "f" #'org-fold-hide-sublevels
            :desc "Unfold all"                   "u" #'org-fold-show-all)
        (:prefix ("p" . "pdf helpers")
            :desc "Select pdf to org buffer"     "b" #'my-open-pdf-as-org-text
            :desc "Convert image to pdf"         "i" #'my-image-to-pdf
            :desc "Select pdf ocrtext to org buffer" "o" #'my-open-pdf-to-org-as-text-with-ocr
            :desc "Remove password from pdf"     "z" 'my-pdf-password-removal)
        :desc "Plak keuze uit kill ring"         "P" #'counsel-yank-pop
        :desc "Tangling: org-babel-tangle"       "t" #'org-babel-tangle
        (:prefix ("s" . "SMILES chemistry")
            :desc "Insert image under Smiles"    "i" #'my-obabel-smiles-insert-image
            :desc "Show image in sxiv"           "s" #'my-obabel-smiles-show-image)
        :desc "Update emacs README.org!!!"       "u" #'my-emacs-config-download-overwrite
        :desc "Visualized undo: vundo"           "v" #'vundo
        :desc "Write this buffer to file"        "w" #'write-file
        :desc "Escape evil mode"                 "Z" #'evil-escape)

    (:prefix ("b") ;; Default Doom keybinding
         :desc "Switch to another buffer"        "b" #'counsel-switch-buffer)

    (:prefix ("c") ;; Default Doom keybinding
        (:prefix ("h" . "ChatGPT, GPTel options")
            :desc "At point to bottom ChatGPT"   "a" #'my-region-select-gptel-send
            :desc "ChatGPT of selected region"   "A" #'gptel-send
            :desc "Open ChatGPT in new buffer"   "c" #'gptel
            :desc "gptel-menu"                   "m" #'gptel-menu
            :desc "gptel-rewrite"                "r" #'gptel-rewrite))

    :desc "Open files in emacs" "e" #'recentf-open-files

    (:prefix ("j" . "Jump around");; An addition to the default Doom keybinding (j is not present!)
            :desc "jump backward one step"       "j" #'evil-jump-backward
            :desc "jump forward one step"        "k" #'evil-jump-forward
            :desc "jump list"                    "l" #'evil-show-jumps)

    (:prefix ("o") ;; Default Doom keybinding
        (:prefix ("l") ;; Default Doom keybinding
            :desc "My way. At point 2 bottom"    "l" #'my-region-select-gptel-send
            :desc "Simple gptel"   "z" #'gptel))
    
    (:prefix ("r" . "org-roam") ;; Similar to the Doom default, SPC n r, but shorter
        :desc "Open random node"                 "a" #'org-roam-node-random
        (:prefix ("d" . "dailies")
            :desc "Previous daily (from daily)"  "<" #'org-roam-dailies-goto-previous-note
            :desc "Next daily (from daily)"      ">" #'org-roam-dailies-goto-next-note
            :desc "Capture date"                 "D" #'org-roam-dailies-capture-date
            :desc "Goto the last daily"          "l" #'my-open-latest-org-roam-daily
            :desc "Goto tomorrow"                "m" #'org-roam-dailies-goto-tomorrow
            :desc "Capture tomorrow"             "M" #'org-roam-dailies-capture-tomorrow
            :desc "Select dailies calendar"      "o" #'org-roam-dailies-goto-date
            :desc "Goto today, paste previous"   "t" #'my-goto-today-paste-previous-daily
            :desc "Capture today"                "T" #'org-roam-dailies-capture-today
            :desc "Goto yesterday"               "y" #'org-roam-dailies-goto-yesterday
            :desc "Capture yesterday"            "Y" #'org-roam-dailies-capture-yesterday)
        :desc "Database sync"                    "D" #'org-roam-db-sync
        :desc "Find node"                        "f" #'org-roam-node-find
        :desc "Find ref"                         "F" #'org-roam-ref-find
        :desc "Insert node"                      "i" #'org-roam-node-insert
        :desc "Message: show roam dir info"      "m" #'my-org-roam-info
        :desc "Capture to node"                  "n" #'org-roam-capture
        :desc "Toggle roam buffer"               "r" #'org-roam-buffer-toggle
        :desc "Launch roam buffer"               "R" #'org-roam-buffer-display-dedicated
        :desc "Search text"                      "s" #'my-search-roam-files
        :desc "Search filename"                  "S" #'my-search-roam-filename
        :desc "UI in browser"                    "u" #'my-org-roam-ui-mode))

(global-set-key (kbd "<escape>")      'keyboard-escape-quit)

(global-set-key (kbd "M-T") (lambda () (interactive) (transpose-words -1)))

(map! :map global-map
      "<mouse-3>" #'context-menu-open)

(after! smartparens
  ;; Enable Smartparens and matching-pair highlighting in Org buffers.
  (add-hook 'org-mode-hook #'smartparens-mode)
  (add-hook 'org-mode-hook #'show-smartparens-mode)

  ;; Source-edit buffers opened with C-c ' use a programming major mode
  ;; such as python-mode, emacs-lisp-mode, or sh-mode.
  (add-hook 'prog-mode-hook #'smartparens-mode)
  (add-hook 'prog-mode-hook #'show-smartparens-mode)

  ;; Treat = and ~ as Org emphasis/verbatim pairs.
  (sp-with-modes '(org-mode)
    (sp-local-pair "=" "="
                  :post-handlers '(:add ("||_" "SPC")))
    (sp-local-pair "~" "~"
                  :post-handlers '(:add ("||_" "SPC")))))

;;(setq org-src-fontify-natively t)

(after! org
  (setq org-src-fontify-natively t
        org-src-tab-acts-natively t)

  (add-hook 'org-src-mode-hook #'smartparens-mode)
  (add-hook 'org-src-mode-hook #'show-smartparens-mode))

(mapc #'disable-theme custom-enabled-themes)
(setq doom-theme 'doom-tokyo-night)

;;(load-theme doom-theme t)
(set-face-attribute 'default nil :background "#121212")

(set-face-attribute 'default nil :height 130 :font "Hack 13")

(after! org-modern
  (custom-set-faces!
    '(org-modern-date-active   :height 1.0 :foreground "#e5c07b")
    '(org-modern-date-inactive :height 1.0 :foreground "#61afef")
    '(org-modern-time-active   :height 1.0 :foreground "#e5c07b")
    '(org-modern-time-inactive :height 1.0 :foreground "#61afef")))

(after! hl-todo
  (setq hl-todo-keyword-faces
        '(("TODO"       . "#7aa2f7")
          ("FIXME"      . "#f7768e")
          ("BUG"        . "#f7768e")
          ("HACK"       . "#bb9af7")
          ("NOTE"       . "#7dcfff")
          ("REVIEW"     . "#9ece6a")
          ("DEPRECATED" . "#e0af68")
          ("WARN"       . "#ff9e64")))

  (add-hook 'prog-mode-hook #'hl-todo-mode)
  (add-hook 'text-mode-hook #'hl-todo-mode)
  (add-hook 'org-mode-hook #'hl-todo-mode))

;; Use a 110-column text area everywhere.
(setq-default fill-column 110)
(setq-default visual-fill-column-width 110)
(setq-default visual-fill-column-center-text t)

;; Do not display the fill-column guide.
(global-display-fill-column-indicator-mode -1)
;; Wrap and center text in all regular buffers.
(global-visual-line-mode 1)
(global-visual-fill-column-mode 1)

(setq display-line-numbers-type 'relative)

(defun my-prog-mode-hook ()
  "Enable wrapped, centered text in programming buffers."
;;  (setq-local fill-column 110)
  (setq-local truncate-lines nil))

(add-hook 'prog-mode-hook #'my-prog-mode-hook)

(defvar my-color-visual-state    "#765825") ;; dark yellow brown
(defvar my-color-insert-state    "#3e6752") ;; pale grey green
;;(defvar my-color-grey-green      "#505753") ;; grey green
(defvar my-color-normal-state    "#453a39") ;; brown terra
(defvar my-color-current-line    "#EF7168") ;; orange red

(defun my-line-number-color-according-to-evil-state ()
  "Change the color of line numbers according to the evil state: normal, insert and visual plus separate color for scratch.org"
  (when (and evil-mode (not buffer-read-only))
    (let ((font-weight (if (or (evil-insert-state-p) (evil-visual-state-p))
                          'bold
                        'normal))
          (line-number-color (if (string= (buffer-name) "scratch.org")
                                my-color-current-line
                              (cond ((evil-insert-state-p) my-color-insert-state)
                                    ((evil-visual-state-p) my-color-visual-state)
                                    (t my-color-normal-state))))
          (line-number-current-line-color (if (string= (buffer-name) "scratch.org")
                                           my-color-insert-state
                                           my-color-current-line)))
      (set-face-foreground 'line-number line-number-color)
      (set-face-foreground 'line-number-current-line line-number-current-line-color)
      (set-face-attribute 'line-number nil :weight font-weight))))

(dolist (hook '(doom-switch-buffer-hook
                doom-first-buffer-hook
                evil-insert-state-entry-hook
                evil-normal-state-entry-hook
                evil-visual-state-entry-hook))
  (add-hook hook 'my-line-number-color-according-to-evil-state))

(custom-set-faces!
  '(line-number-current-line :foreground "#EF7168"))

(scroll-bar-mode -1)

(defun my-beach-or-dark-theme-switch ()
  "Switch between my-beach-theme and my-dark-theme."
  (interactive)
  (if (eq (car custom-enabled-themes) 'doom-tokyo-night)
      (progn
        (load-theme 'leuven t)
        (set-frame-parameter (selected-frame) 'alpha '(100 100))
        (message "Theme switched for beach settings; in bright light conditions."))
    (progn
      (load-theme 'doom-tokyo-night t)
      (set-frame-parameter (selected-frame) 'alpha '(85 80))
      (message "Theme switched to my dark theme."))))

(defun my-transparency-toggle ()
  "Switch transparency back and forth."
  (interactive)

  (if (equal (frame-parameter (selected-frame) 'alpha) '(100 100))
      (progn
        (set-frame-parameter (selected-frame) 'alpha '(85 80))
        (add-to-list 'default-frame-alist '(alpha 85 80)))
    (set-frame-parameter (selected-frame) 'alpha '(100 100))))

(defvar modeline-hidden nil)

(setq-default mode-line-format (default-value 'mode-line-format))

(defun my-modeline-toggle ()
  "Switch modeline on/off."
  (interactive)

  (if (equal mode-line-format nil)
      (setq mode-line-format (default-value 'mode-line-format))
    (setq mode-line-format nil)))

(defun my-line-numbers-toggle ()
  "Switch line numbers on/off."
  (interactive)

  (if display-line-numbers-mode
      (display-line-numbers-mode 0)
    (display-line-numbers-mode 1)))

(defun my-distractionfree-toggle ()
  "Switch from my normal environment to distraction free and back."
  (interactive)

  (my-line-numbers-toggle)
  (my-modeline-toggle)
  (my-transparency-toggle))

;;( defun my-column-width-toggle ()
 ;;  "Toggle the width of the characters."
 ;;  (interactive)

 ;;  (if (equal fill-column 110)
 ;;      (setq fill-column 140)
 ;;    (setq fill-column 110)))


(defun my-column-width-toggle ()
  "Toggle the current buffer's text width between 110 and 140 columns."
  (interactive)
  (let ((width (if (equal visual-fill-column-width 110) 140 110)))
    (setq-local fill-column width)
    (setq-local visual-fill-column-width width)
    ;; Refresh the centered area if visual-fill-column is active.
    (when (bound-and-true-p visual-fill-column-mode)
      (visual-fill-column-mode -1)
      (visual-fill-column-mode 1))
    (message "Text width: %d columns" width)))

(setq! evil-want-Y-yank-to-eol nil)

(setq evil-normal-state-cursor '(box "tomato")
      evil-insert-state-cursor '(bar "white")
      evil-visual-state-cursor '(hollow "orange"))

(setq evil-goggles-duration 1.0)

(unless (file-exists-p (expand-file-name "~/.config/doom/scratch.org"))
  (with-temp-file (expand-file-name "~/.config/doom/scratch.org")
    (insert "* ❗ An _org-mode_ ~scratch buffer~ /for/ *hacking* ❗"
            "Just delete this text, this doesn't need to be sticky!")))

(add-to-list 'auto-mode-alist '("\\.ino\\'" . c-mode))

(setq confirm-kill-emacs nil)

(require 'calc)
(require 'subr-x)

(defconst my-currency-symbols
  '("$" "€" "£" "¥" "₹" "₽" "₩" "₪" "₫" "₴"
    "₦" "₱" "฿" "₡" "₲" "₵" "₸" "₺" "₼" "₾"
    "₭" "₮" "₥" "₢" "₠" "¢" "₿"))

(defun my-calculate-prose-at-point ()
  "Calculate the arithmetic expression around point."
  (interactive)
  (let* ((currency-regexp (regexp-opt my-currency-symbols))
         (allowed-chars
          (concat "0-9.,+*/() \t"
                  (apply #'concat my-currency-symbols)
                  "-"))
         start end expression currency result)

    ;; Find the surrounding expression.
    (save-excursion
      (skip-chars-backward allowed-chars)
      (setq start (point))
      (skip-chars-forward allowed-chars)
      (setq end (point)))

    ;; Remove surrounding whitespace and a final period.
    (setq expression
          (string-trim
           (buffer-substring-no-properties start end)))

    (when (string-suffix-p "." expression)
      (setq expression (substring expression 0 -1)))

    (when (string-empty-p expression)
      (user-error "No arithmetic expression found at point"))

    ;; Remember the first currency symbol.
    (dolist (symbol my-currency-symbols)
      (when (and (null currency)
                 (string-match-p (regexp-quote symbol) expression))
        (setq currency symbol)))

    ;; Remove commas and currency symbols before calculating.
    (setq expression
          (replace-regexp-in-string
           (regexp-opt (cons "," my-currency-symbols))
           ""
           expression))

    (condition-case err
        (setq result (calc-eval expression))
      (error
       (user-error "Cannot calculate %S: %s"
                   expression
                   (error-message-string err))))

    ;; Insert after an existing equals sign, or create one.
    (goto-char end)
    (skip-chars-forward " \t")

    (if (eq (char-after) ?=)
        (forward-char 1)
      (insert " = "))

    (skip-chars-forward " \t")
    (insert (or currency "") result)))

(use-package! vterm-toggle
  :after vterm
  :config
  (setq vterm-toggle-fullscreen-p nil)
  (add-to-list 'display-buffer-alist
               '((lambda (buffer-or-name _)
                   (let ((buffer (get-buffer buffer-or-name)))
                     (with-current-buffer buffer
                       (or (equal major-mode 'vterm-mode)
                           (string-prefix-p vterm-buffer-name (buffer-name buffer))))))
           (display-buffer-reuse-window display-buffer-same-window))))

(use-package! evil-ghostel
  :after (ghostel evil)
  :hook (ghostel-mode . evil-ghostel-mode))

(after! gptel
  (setq gptel-api-key
        (string-trim
         (with-temp-buffer
           (insert-file-contents "~/stack/Code/OpenAI/api_key")
           (buffer-string))))
  (setq gptel-backend
        (gptel-make-openai "OpenAI"
          :key gptel-api-key
          :stream t))
  ;;  (setq gptel-model "gpt-5.6-luna")) ;; this was a great model, and cheap
  (setq gptel-model "gpt-6.1-terra"))

(defun my-region-select-gptel-send ()
  "Select text at point to the end of buffer and send this to the LLM (gptel-send). The output will be generated at the bottom of the buffer."
  (interactive)
  (beginning-of-line)      ; Save the current point position as the starting point of the selection
  (let ((start (point)))
    (goto-char (point-max)); Move the cursor to the end of the buffer
    (setq my-end (point))  ; Remember the end of the selection
    (goto-char start)      ; Set the mark at the starting point
    (set-mark (point))
    (goto-char my-end)     ; Move the cursor to the end of the buffer and execute 'gptel-send'
    (call-interactively 'gptel-send)
    (deactivate-mark)))    ; Deselect the region

(setq org-modern-star '( "◉" "○" "✿" "✸" "⁖" ))
(after! org
  (setq org-startup-indented nil)
  ;; Disable it even if another startup setting enables it.
  (add-hook 'org-mode-hook (lambda () (org-indent-mode -1)) t))

(custom-set-faces
  '(org-level-1 ((t (:inherit outline-1 :height 1.5))))
  '(org-level-2 ((t (:inherit outline-2 :height 1.4))))
  '(org-level-3 ((t (:inherit outline-3 :height 1.3))))
  '(org-level-4 ((t (:inherit outline-4 :height 1.2))))
  '(org-level-5 ((t (:inherit outline-5 :height 1.1))))
  '(org-document-title ((t (:inherit org-level-1 :height 1.6)))))

(setq org-hide-emphasis-markers t)
(with-eval-after-load 'org
  (setq org-ellipsis " ▼ "))
(setq org-startup-with-inline-images t)
(setq org-hidden-keywords '(title))

(use-package! org-auto-tangle
  :defer t
  :hook (org-mode . org-auto-tangle-mode))

(defun my-export-org-table-to-system-clipboard ()
  "Export the org-mode table at point as a CSV file in system memory and copy to clipboard."
  (interactive)
  (let* ((temp-dir "/dev/shm/temp/")
         (file (concat temp-dir "wismij.csv")))
    (unless (file-directory-p temp-dir)
      (make-directory temp-dir t))
    (org-table-export file "orgtbl-to-csv")
    (with-temp-buffer
      (insert-file-contents file)
      (clipboard-kill-region (point-min) (point-max))))
    (my-convert-comma-to-tab-in-clipboard))

(defun my-convert-tabs-to-org-table-in-clipboard ()
  "Convert tabs to org table format in clipboard contents."
  (interactive)
  (with-temp-buffer
    (clipboard-yank)
    (goto-char (point-min))
    (while (search-forward "\t" nil t)
      (replace-match " | "))
    (goto-char (point-min))
    (insert "| ")
    (while (search-forward "\n" nil t)
      (replace-match " |\n| "))
    (goto-char (point-max))
    (insert " |")
    (clipboard-kill-region (point-min) (point-max))))

(defun my-convert-comma-to-tab-in-clipboard ()
  "Convert commas to tabs in clipboard contents."
  (interactive)
  (with-temp-buffer
    (clipboard-yank)
    (goto-char (point-min))
    (while (search-forward "," nil t)
      (replace-match "\t" nil nil))
    (clipboard-kill-region (point-min) (point-max))))

(setq org-roam-dailies-capture-templates
    (let ((head
           (concat "#+title: %<%Y-%m-%d (%A)>\n"
                    "* TODO van vandaag [/]\n")))
         `(("a" "Aantekeningen van vandaag" entry
           "* %<%H:%M> %?"
           :if-new (file+head+olp "%<%Y-%m-%d>.org" ,head (""))))))

(use-package org-roam
  :custom
  (org-roam-directory (if (string-equal system-name "work")
                         "~/Shared_directory/RoamNotes"
                       "~/stack/Command_line/RoamNotes"))
  (org-roam-dailies-directory "daily/")
  (org-roam-completion-everywhere t)
  :config
  (org-roam-db-autosync-enable))

(defun my-search-roam-files ()
    "Search using `counsel-rg` in the set org-roam-directory."
    (interactive)
    (counsel-rg nil org-roam-directory))

(defun my-search-roam-filename ()
    "Search filenames using `counsel-find-file` in the set org-roam-directory."
    (interactive)
    (counsel-find-file org-roam-directory))

(defun my-org-roam-info ()
  "Show info of current org-roam dir and `daily` subdirectory."
  (interactive)
  (let* ((daily-dir (expand-file-name "daily" org-roam-directory))
         (all-files-roam (directory-files org-roam-directory nil))
         (org-files-roam (cl-remove-if-not #'(lambda (file) (string-match-p "\\.org$" file)) all-files-roam))
         (non-org-files-roam (cl-remove-if #'(lambda (file) (string-match-p "\\.org$" file)) all-files-roam))
         (all-files-daily (directory-files daily-dir nil))
         (org-files-daily (cl-remove-if-not #'(lambda (file) (string-match-p "\\.org$" file)) all-files-daily))
         (non-org-files-daily (cl-remove-if #'(lambda (file) (string-match-p "\\.org$" file)) all-files-daily))
         (org-file-count-roam (length org-files-roam))
         (org-file-count-daily (length org-files-daily))
         (org-file-count-total (+ org-file-count-roam org-file-count-daily))
         (total-lines-org 0)
         (total-words-org 0)
         (total-lines-daily 0)
         (total-words-daily 0))

    ;; Calculate lines and words for org files in the 'daily' directory
    (dolist (file (directory-files daily-dir nil "\\.org$"))
      (with-temp-buffer
        (insert-file-contents (expand-file-name file daily-dir))
        (setq total-lines-daily (+ total-lines-daily (count-lines (point-min) (point-max))))
        (setq total-words-daily (+ total-words-daily (count-words (point-min) (point-max))))))

    ;; Calculate lines and words for org files in the main directory
    (dolist (file org-files-roam)
      (with-temp-buffer
        (insert-file-contents (expand-file-name file org-roam-directory))
        (setq total-lines-org (+ total-lines-org (count-lines (point-min) (point-max))))
        (setq total-words-org (+ total-words-org (count-words (point-min) (point-max))))))
    (message "Statistics about my second brain 🤓.
Brain shelve: %s.

+------------+--------+--------+-------+
|            | Total  | Roam   | Daily |
+------------+--------+--------+-------+
|org files   |  %5d |  %5d | %5d |
|line numbers|  %5d |  %5d | %5d |
|word count  | %5d | %5d | %5d |
+------------+--------+--------+-------+"
             org-roam-directory
             org-file-count-total org-file-count-roam org-file-count-daily
             (+ total-lines-org total-lines-daily) total-lines-org total-lines-daily
             (+ total-words-org total-words-daily) total-words-org total-words-daily)))

(defun my-open-latest-org-roam-daily ()
  "Open the last org roam daily file based on date in roam filename"
  (interactive)
  (setq my-org-roam-dailies-dir (concat org-roam-directory org-roam-dailies-directory))
  (let ((files (directory-files my-org-roam-dailies-dir nil "^[0-9]\\{4\\}-[0-9]\\{2\\}-[0-9]\\{2\\}\\.org$")))
    (when files
      (find-file (expand-file-name (car (last (sort files #'string<))) my-org-roam-dailies-dir)))))

(defun my-goto-today-paste-previous-daily ()
  "Create a new daily containing previous daily note data"
  (interactive)

  ; Go to today's daily note
  (org-roam-dailies-goto-today)

  ; Set the dailies directory
  (setq my-org-roam-dailies-dir (concat org-roam-directory "/" org-roam-dailies-directory))
  ; Get the list of files in the org-roam-dailies directory named YYYY-MM-DD.org
  (let* ((files (directory-files my-org-roam-dailies-dir nil "^[0-9]\\{4\\}-[0-9]\\{2\\}-[0-9]\\{2\\}\\.org$"))
         ; Filter only the daily notes files
         (last-file (car (last (sort files #'string<))))
         ; Get the last daily note file
         (file-path (expand-file-name last-file my-org-roam-dailies-dir)))

    ; If we found a daily note file
    (when last-file
      ; Open the file in a hidden buffer
      (with-current-buffer (find-file-noselect file-path)
        ; Save the position to preserve point position
        (save-excursion
          ; Go to the beginning of the buffer
          (goto-char (point-min))
          ; Skip the first header lines
          (forward-line 5)
          ; Copy the content of the daily note from there
          (copy-region-as-kill (point) (point-max)))))

    ; Paste the copied content in the current buffer
    (yank)))

(use-package! websocket
    :after org-roam)

(use-package! org-roam-ui
    :after org-roam
    :config
    (setq org-roam-ui-sync-theme t
          org-roam-ui-follow t
          org-roam-ui-update-on-save t
          org-roam-ui-open-on-start nil))
          ;; changed, otherwise websocket is always opened when using emacs...
          ;; NOTE: testen en keuze maken..
          ;;org-roam-ui-open-on-start t))

(defun my-org-roam-ui-mode ()
  "Start org-roam-ui and open it in the browser."
  (interactive)
  (unless org-roam-ui-mode
    (org-roam-ui-mode 1))
  (org-roam-ui-open))

(defun my-toggle-hacking-layout ()
  "Toggle between a single buffer screen and layout with message window and scratch buffer."
  (interactive)
  (if (= (count-windows) 1)
      (progn
        ;; Setting up complex hacking layout
        (split-window-right)
        (switch-to-buffer "*Messages*")
        (split-window-right)
        (switch-to-buffer "scratch.org")
        (+evil/window-move-right)
        (+evil/window-move-right)
        (windmove-left)
        (balance-windows)
        (windmove-left)
        (enlarge-window -30 t)
        (windmove-right)
        (message "Changed to complex hacking layout"))
    (progn
      ;; Restore to a simple single buffer layout
        (doom/window-maximize-buffer))))

(defun my-emacs-config-download-overwrite ()
  "Use Github version of my Doom Emacs config, the README.org, and make backup."
  (interactive)
  (let ((current-readme-org "~/.config/doom/README.org")
        (backup-readme-org (concat "~/.config/doom/README_" (format-time-string "%Y-%m-%d") ".org"))
        (online-readme-org "https://raw.githubusercontent.com/Prutserdt/dotfiles/refs/heads/master/.config/doom/README.org"))
    (if (yes-or-no-p "Are you sure you want to overwrite README.org? ")
        (progn
          (copy-file current-readme-org backup-readme-org t)
          (url-copy-file online-readme-org current-readme-org t)
          (message "README.org updated and backup saved as %s" backup-readme-org))
      (message "Operation aborted"))))

(defun my-generate-org-links-to-pictures-subdir (dir)
  "Create Org-mode links for displaying images in `nsxiv` of subdirectories."
  (interactive "DDirectory: ")
  (dolist (subdir (seq-filter 'file-directory-p (directory-files dir t "^[^.].*\\.?$")))
    (when (seq-find (lambda (f) (member (file-name-extension f) '("jpeg" "jpg" "png" "gif")))
                    (directory-files subdir t "^[^.].*\\(jpeg\\|jpg\\|png\\|gif\\)$"))
      ;; Extract the last directory name from the full path, used for the hyperlink
      (let ((last-dir (file-name-nondirectory (directory-file-name subdir))))
        ;; Insert an Org-mode link with a shell command to display images using `nsxiv`
        (insert (concat "[[shell: cd " subdir "; find . -maxdepth 1 -type f -iname '*.jpeg' -o -iname '*.jpg' -o -iname '*.png' -o -iname '*.gif' | sort | nsxiv -ftio][" last-dir "]]\n"))))))

(defun my-asset-allocation-in-time ()
  "Show my asset allocation versus time."
  (interactive)
  (let* ((script-path
          (expand-file-name
           "~/stack/Documenten/Aandelen/Plotten_AA_in_de_tijd.py"))
         (default-directory (file-name-directory script-path))
         (python (or (executable-find "python3")
                     (executable-find "python")))
         (output-buffer "*Python Output*"))
    (unless python
      (user-error "Python executable not found"))

    (shell-command
     (format "notify-send -t 1000 %s"
             (shell-quote-argument "Displaying my AA plot")))

    (let ((status (call-process python nil output-buffer t script-path)))
      (if (zerop status)
          (message "Python script executed: %s" script-path)
        (pop-to-buffer output-buffer)
        (error "Python script failed with status %s" status)))))

(defun my-open-pdf-as-org-text (pdf-file)
  "Insert text from a PDF file into a new Org mode buffer using pdftotext."
  (interactive "fSelect PDF file: ")
  (let ((buf (generate-new-buffer "*PDF Text*")))
    (with-current-buffer buf
      (org-mode)
      (start-process
       "pdftotext" buf "pdftotext" pdf-file "-"))
    (switch-to-buffer buf)))

(defun my-open-pdf-to-org-as-text-with-ocr ()
  "Convert a PDF with OCR and open the text in a new Org mode buffer."
  (interactive)
  (let ((pdf-file (read-file-name "Select PDF file: "))
        (ocr-output (make-temp-file "ocr-output" nil ".pdf"))
        (text-output (make-temp-file "ocr-text" nil ".txt")))
    (shell-command (format "ocrmypdf -l eng %s %s" pdf-file ocr-output))
    (shell-command (format "pdftotext %s %s" ocr-output text-output))
    (with-temp-buffer
      (insert-file-contents text-output)
      (org-mode)
      (switch-to-buffer (current-buffer))
      (rename-buffer "*OCR Output*" t))
    (delete-file ocr-output)
    (delete-file text-output)
    (message "Text extracted from %s" pdf-file)))

(defun my-pdf-password-removal ()
  "Remove password of pdf and save under another name."
  (interactive)
  (let* ((pdf-file (read-file-name "PDF file: "))
         (dir (file-name-directory pdf-file))
         (base-name (file-name-base pdf-file))
         (pass-ps (concat dir base-name ".ps"))
         (password-removed-pdf (concat dir base-name "_password_removed.pdf")))
    (shell-command (format "pdftops %s %s" (shell-quote-argument pdf-file) (shell-quote-argument pass-ps)))
    (shell-command (format "ps2pdf %s %s" (shell-quote-argument pass-ps) (shell-quote-argument password-removed-pdf)))
    (delete-file pass-ps)
    (message "PDF file converted to unlocked PDF: %s" password-removed-pdf)))

(defun my-image-to-pdf ()
  "Convert an image file to a PDF and save as pdf, then open the PDF."
  (interactive)
  (let* ((image-file (read-file-name "Image file: "))
         (dir (file-name-directory image-file))
         (base-name (file-name-base image-file))
         (pdf-file (concat dir base-name ".pdf")))
    (shell-command (format "convert %s %s" (shell-quote-argument image-file) (shell-quote-argument pdf-file)))
    (message "Image converted to PDF: %s" pdf-file)
    (find-file pdf-file)
    (pdf-view-mode)))  ;; Open the PDF file in pdf-view-mode

(setq default-input-method "latin-prefix")
;;(add-hook 'org-mode-hook 'toggle-input-method)

(defun my-insert-characters-and-text ()
  "Insert a chosen character/text and switch to insert state in Evil."
  (interactive)
  (let* ((characters
          '(("K€ KEuro" . "K€")
            ("€ Euro" . "€")
            ("° Graad" . "°")
            ("µ micro" . "µ")
            ("¹ Tot de macht 1" . "¹")
            ("² Tot de macht 2" . "²")
            ("³ Tot de macht 3" . "³")
            ("Ä A met trema" . "Ä")
            ("Correct title" . "The Äkta overlords")
            ("Note: Ctrl \\ to toggle-input-method" . "")))
         (choice (completing-read "Select a character: "
                                  (mapcar #'car characters)
                                  nil t))
         (chosen-character (cdr (assoc choice characters))))
    (when chosen-character
      (evil-change-state 'insert)
      (insert chosen-character))))

(defun my-obabel-smiles-show-image ()
  "Show molecular structure from SMILES at point. This requires the command line program 'obable'  and 'nsxiv'. The image is shown in a terminal in emacs"
  (interactive)
  (let ((temp-dir "/dev/shm/temp")
        (smiles (thing-at-point 'line)))
    ;; Create the temp directory if it doesn't exist
    (unless (file-exists-p temp-dir)
      (make-directory temp-dir t))
    (let ((output-file (expand-file-name "output_file.png" temp-dir)))
      (shell-command (concat "obabel -xb -:" (shell-quote-argument smiles) " -O " (shell-quote-argument output-file) " -xp 400 &"))
      (sleep-for 0.5)
      (shell-command (concat "nsxiv " (shell-quote-argument output-file)))))
    (sleep-for 1)
    (doom/window-maximize-buffer))

(defun my-obabel-smiles-insert-image (output-file)
  "Insert image of molecular structure from a text line consisting of SMILES code at point, and paste the image the line below that. This requires the command line package 'obabel' and the image needs to be saved somewhere."
  (interactive "FOutput file location:")
  (let ((smiles (thing-at-point 'line)))
    ;; Generate image from SMILES using Open Babel
    (shell-command
     (concat "obabel -xb -:" (shell-quote-argument smiles)
             " -O " (shell-quote-argument output-file)
             " -xp 400 &"))
    (doom/window-maximize-buffer) ; Maximize buffer window
    (forward-line) ; Move to the next line
    (insert (format "[[file:%s]]" output-file))
    (newline)
    (previous-line)
    (sleep-for 0.5)
    (execute-kbd-macro (kbd "RET"))))
