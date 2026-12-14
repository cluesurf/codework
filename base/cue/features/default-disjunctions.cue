// Starred defaults select a preferred value unless narrowed by a stricter constraint.
config: {
	workers: *4 | (int & >0)
}

defaultConfig:    config                   // {workers: 4}
overriddenConfig: config & {workers: 16}   // {workers: 16}
