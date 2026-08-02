;;; config.el -*- lexical-binding: t; -*-

;; Twoje dane (przydatne np. do Git i GPG w Emacsie)
(setq user-full-name "Jan Gorski"
      user-mail-address "janagorski@example.com")

;; Ustawienia wyglądu
(setq doom-theme 'doom-one)
(setq doom-font (font-spec :family "JetBrains Mono" :size 14))

;; Włączenie numerowania linii
(setq display-line-numbers-type t)
