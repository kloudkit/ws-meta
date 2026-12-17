package env

import (
	"list"
	"strings"
)

#Version: =~"^[0-9]+\\.[0-9]+\\.[0-9]+$"

#Page: =~"^/[\\w./-]+$"

#Group: {
	name?:      string
	reference?: #Page
	properties: [string]: #Prop

	_sorted: true & list.IsSorted([for k, _ in properties {k}], list.Ascending)
}

#Prop: {
	type:             "string" | "boolean" | "integer" | "path" | "list"
	default:          _
	since:            #Version & !="0.2.2"
	description:      string & !=""
	reference?:       #Page | null
	anchor?:          =~"^[a-z0-9_-]+$"
	longDescription?: string
	example?:         string
	scope?:           "platform" | "org" | "project"
	secret?:          bool
	pattern?:         string
	env:              =~"^WS_[A-Z0-9_]+$"

	if type == "boolean" {default: *false | bool}
	if type == "integer" {default: *null | int}
	if type == "string" {default: *null | string}
	if type == "path" {default: *null | =~"^(~|~/.*|/.*)$"}
	if type == "list" {
		default:   *null | string
		delimiter: *" " | "," | ";"

		if pattern != _|_ {
			if (default & string) != _|_ {
				_defaultTokens: [for t in strings.Split(default, delimiter) if strings.TrimSpace(t) != "" {strings.TrimSpace(t)}] & [...=~"^(?:\(pattern))$"]
			}
			if example != _|_ {
				_exampleTokens: [for t in strings.Split(example, delimiter) if strings.TrimSpace(t) != "" {strings.TrimSpace(t)}] & [...=~"^(?:\(pattern))$"]
			}
		}
	}
	if (secret & true) != _|_ {default: !~"^file:" | null}

	if pattern != _|_ if type != "list" {
		if (default & string) != _|_ {default: =~"^(?:\(pattern))$"}
		if example != _|_ {example: =~"^(?:\(pattern))$"}
	}
}

#Deprecated: {
	use:      =~"^WS_[A-Z0-9_]+$" | null
	since:    #Version
	removed?: #Version
	message?: string & !=""

	if use == null {message: string}
	if removed == _|_ {
		use:     string
		message: string
	}
}

_live: {for _, gv in envs for _, p in gv.properties {(p.env): true}}

_sorted: {
	groups:  true & list.IsSorted([for g, _ in envs {g}], list.Ascending)
	aliases: true & list.IsSorted([for a, _ in deprecated {a}], list.Ascending)
}

envs: [string]~(G,_): #Group & {properties: [string]~(K,_): env: "WS_\(strings.ToUpper(G))_\(strings.ToUpper(K))"}
deprecated: [string]: #Deprecated & {use: null | or([for k, _ in _live {k}])}
