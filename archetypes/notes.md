---
date: {{ .Date }}
{{- with getenv "HUGO_NOTE_TITLE" }}
title: {{ . | jsonify (dict "noHTMLEscape" true) }}
{{- end }}
{{- with getenv "HUGO_NOTE_SOURCE" }}
source: {{ . | jsonify (dict "noHTMLEscape" true) }}
{{- end }}
---

