package env

let E = envs
let D = deprecated
let M = groups

out: {
	envs: {for g, keys in E {
		let gv = [if M[g] != _|_ {M[g]}, {}][0]
		(g): {
			for f, v in gv {(f): v}
			properties: {for k, p in keys {
				(k): {
					for f, v in p if f != "anchor" && f != "reference" {(f): [if f == "longDescription" {v + "\n"}, v][0]}

					let pages = [if p.reference != _|_ {p.reference}, if gv.reference != _|_ {gv.reference}]
					if len(pages) > 0 if pages[0] != null if p.anchor != _|_ {reference: "\(pages[0])#\(p.anchor)"}
					if len(pages) > 0 if pages[0] != null if p.anchor == _|_ {reference: pages[0]}
				}
			}}
		}
	}}
	boolean:    _boolean
	deprecated: {for n, d in D {(n): {for f, v in d {(f): [if f == "message" {v + "\n"}, v][0]}}}}
}

_jsonType: {
	boolean: "boolean"
	integer: "integer"
	string:  "string"
	path:    "string"
	list:    "string"
}

schema: {
	"$schema": "https://json-schema.org/draft/2020-12/schema"
	title:     "Kloud Workspace environment variables"
	type:      "object"
	properties: {for g, keys in envs for k, p in keys {
		(p.env): {
			type:        _jsonType[p.type]
			description: p.description
			if p.default != null {default: p.default}
			if p.type == "list" {"x-delimiter": p.delimiter}
			if p.pattern != _|_ if p.type != "list" {pattern: "^(?:\(p.pattern))$"}
		}
	}}
}
