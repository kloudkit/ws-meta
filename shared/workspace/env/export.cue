package env

let E = envs
let D = deprecated

out: {
	envs: {for g, gv in E {
		(g): {
			for f, v in gv if f != "properties" {(f): v}
			properties: {for k, p in gv.properties {
				(k): {
					for f, v in p if f != "anchor" && f != "reference" {(f): [if f == "longDescription" {v + "\n"}, v][0]}

					let pages = [if p.reference != _|_ {p.reference}, if gv.reference != _|_ {gv.reference}]
					if len(pages) > 0 if pages[0] != null if p.anchor != _|_ {reference: "\(pages[0])#\(p.anchor)"}
					if len(pages) > 0 if pages[0] != null if p.anchor == _|_ {reference: pages[0]}
				}
			}}
		}
	}}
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
	properties: {for g, gv in envs for k, p in gv.properties {
		(p.env): {
			type:        _jsonType[p.type]
			description: p.description
			if p.default != null {default: p.default}
			if p.pattern != _|_ if p.type != "list" {pattern: "^(?:\(p.pattern))$"}
		}
	}}
}
