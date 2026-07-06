class_name FeatureInteractor

# --- Main API ---

static func is_production() -> bool:
	return OS.has_feature("production")
