;; -*- mode: emacs-lisp; lexical-binding: t -*-
;;; packages.el --- agent-shell layer packages file for Spacemacs

(defconst agent-shell-packages
  '(
    (shell-maker :location (recipe :fetcher github :repo "xenodium/shell-maker"))
    (acp         :location (recipe :fetcher github :repo "xenodium/acp.el"))
    (agent-shell :location (recipe :fetcher github :repo "lesliebinbin/agent-shell"))
    latex-to-svg-backend
    agent-shell-math-renderer
    ))

(defun agent-shell/init-shell-maker ()
  (use-package shell-maker
    :demand t))

(defun agent-shell/init-acp ()
  (use-package acp
    :demand t))


(defun agent-shell/init-agent-shell ()
  (use-package agent-shell
    :defer t
    :after (shell-maker acp)
    :init
    (spacemacs/set-leader-keys "as" 'agent-shell)
    :config
    )
  )

(defun agent-shell/init-latex-to-svg-backend ()
  (use-package latex-to-svg-backend
    :defer t))

(defun agent-shell/init-agent-shell-math-renderer ()
  (use-package agent-shell-math-renderer
    :defer t
    :after (agent-shell latex-to-svg-backend)))
