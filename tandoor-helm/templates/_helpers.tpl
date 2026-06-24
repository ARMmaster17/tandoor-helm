{{/*
Expand the name of the chart.
*/}}
{{- define "tandoor-helm.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "tandoor-helm.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "tandoor-helm.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "tandoor-helm.labels" -}}
helm.sh/chart: {{ include "tandoor-helm.chart" . }}
{{ include "tandoor-helm.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "tandoor-helm.selectorLabels" -}}
app.kubernetes.io/name: {{ include "tandoor-helm.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Name used by Tandoor web service
*/}}
{{- define "tandoor-helm.webServiceName" -}}
{{- include "tandoor-helm.fullname" . -}}
{{- end }}

{{/*
Name used by internal postgres service
*/}}
{{- define "tandoor-helm.postgresServiceName" -}}
{{- printf "%s-db-recipes" (include "tandoor-helm.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Name of generated secret unless an existing secret is provided
*/}}
{{- define "tandoor-helm.secretName" -}}
{{- if .Values.tandoor.existingSecret }}
{{- .Values.tandoor.existingSecret -}}
{{- else }}
{{- printf "%s-env" (include "tandoor-helm.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}
{{- end }}

{{/*
Static files pvc name
*/}}
{{- define "tandoor-helm.staticPvcName" -}}
{{- printf "%s-static" (include "tandoor-helm.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Media files pvc name
*/}}
{{- define "tandoor-helm.mediaPvcName" -}}
{{- printf "%s-media" (include "tandoor-helm.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Postgres pvc name
*/}}
{{- define "tandoor-helm.postgresPvcName" -}}
{{- printf "%s-postgresql" (include "tandoor-helm.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}
