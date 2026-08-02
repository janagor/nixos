;;; init.el -*- lexical-binding: t; -*-
(doom! :input
       :completion
       company           ; auto-uzupełnianie
       vertico           ; nowoczesna wyszukiwarka komend/plików

       :ui
       doom              ; domyślny wygląd
       doom-dashboard    ; ekran startowy
       hl-todo           ; podświetlanie TODO w kodzie
       modeline          ; dolny pasek statusu
       treemacs          ; drzewo plików

       :editor
       (evil +everywhere); klawiszologia Vima
       file-templates    ; szablony dla nowych plików
       snippets          ; snippety kodu

       :emacs
       dired             ; menedżer plików Emacsa
       undo              ; lepsze cofanie zmian
       vc                ; wbudowana obsługa Git/SVN

       :tools
       eval              ; uruchamianie kodu w edytorze
       lookup            ; skakanie do definicji (go-to-definition)
       magit             ; wybitny klient Git

       :lang
       emacs-lisp        ; niezbędne do samego Emacsa
       nix               ; obsługa składni Nix!
       markdown          ; obsługa Markdown
       org               ; potężny Org-mode
       python            ; wsparcie dla Pythona
       sh                ; obsługa skryptów bash/zsh

       :config
       (default +bindings +smartparens))
