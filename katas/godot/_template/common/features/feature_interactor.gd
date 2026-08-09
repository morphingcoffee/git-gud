class_name FeatureInteractor

## Pure feature checks — no scene tree, so this is a static class rather than an
## autoload (docs/godot-kata-patterns.md, P-feature-static / T-static-vs-autoload).
## `production` comes from custom_features on the ship export presets.

# --- Main API ---

static func is_production() -> bool:
	return OS.has_feature("production")
