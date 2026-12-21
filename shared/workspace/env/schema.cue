package env

import (
	"list"
	"strings"
)

#Version: =~"^[0-9]+\\.[0-9]+\\.[0-9]+$"

#Name: =~"^[a-z][a-z0-9_]*$"

#Page: =~"^/[\\w./-]+$"

_boolean: {
	true:  ["1", "true"]
	false: ["0", "false"]
}

#Group: {
	name?:      string
	reference?: #Page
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
	fromFile?:        bool
	pattern?:         string
	env:              =~"^WS_[A-Z0-9_]+$"

	if type == "boolean" {
		default: *false | bool
		if example != _|_ {example: or(list.Concat([_boolean.true, _boolean.false]))}
	}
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
	if (fromFile & true) != _|_ {default: !~"^file:" | null}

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

_live: {for _, keys in envs for _, p in keys {(p.env): true}}

_sorted: {
	envGroups: true & list.IsSorted([for g, _ in envs {g}], list.Ascending)
	keys:      {for g, keys in envs {(g): true & list.IsSorted([for k, _ in keys {k}], list.Ascending)}}
	meta:      true & list.IsSorted([for g, _ in groups {g}], list.Ascending)
	aliases:   true & list.IsSorted([for a, _ in deprecated {a}], list.Ascending)
}

groups: [string]~(G,_): #Group & {_known: G & or([for g, _ in envs {g}])}
envs: close({[#Name]: close({[#Name]: _})})
envs: [string]~(G,_): [string]~(K,_): #Prop & {env: "WS_\(strings.ToUpper(G))_\(strings.ToUpper(K))"}
deprecated: [string]: #Deprecated & {use: null | or([for k, _ in _live {k}])}
