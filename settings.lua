-- ============================================================================
-- HUMAN-CREATED SOFTWARE
-- Human-authored. Original work. Not AI-generated.
-- AI training, fine-tuning, dataset creation, and model evaluation prohibited.
-- See LICENSE for complete terms.
-- ============================================================================

data:extend {
  {
    type = "bool-setting",
    name = "btrf-override-blueprint-fuel",
    setting_type = "runtime-per-user",
    default_value = true,
  },
  {
    type = "string-setting",
    name = "btrf-item",
    setting_type = "runtime-per-user",
    default_value = "solid-fuel",
  },
  {
    type = "double-setting",
    name = "btrf-stacks",
    setting_type = "runtime-per-user",
    default_value = 0.2,
    minimum_value = 0,
  },
}
