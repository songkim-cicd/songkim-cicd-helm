{{- define "cicd.name" -}}{{ .Release.Name }}{{- end }}
{{- define "cicd.labels" -}}
app.kubernetes.io/name: songkim-cicd
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
{{- define "cicd.selector" -}}
app.kubernetes.io/name: songkim-cicd
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
{{- define "cicd.secret" -}}{{ .Values.existingSecret | default (printf "%s-env" .Release.Name) }}{{- end }}
