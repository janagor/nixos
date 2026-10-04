;;; config.el -*- lexical-binding: t; -*-

;; Twoje dane (przydatne np. do Git i GPG w Emacsie)
(setq user-full-name "Jan Gorski"
      user-mail-address "janagorski@example.com")

;; Ustawienia wyglądu
(setq doom-theme 'catppuccin
      catppuccin-flavor 'latte)
(setq doom-font (font-spec :family "JetBrains Mono" :size 14))

;; Włączenie numerowania linii
(setq display-line-numbers-type t)

;; Make Ctrl-C act like Escape in Evil mode.
(global-set-key (kbd "C-c") #'evil-normal-state)
