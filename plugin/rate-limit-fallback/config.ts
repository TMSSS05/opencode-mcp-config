const DEFAULT_CONFIG = {
  enabled: true,
  fallbackModel: "opencode/big-pickle",
  cooldownMs: 300000,
  patterns: ["rate limit", "usage limit", "too many requests", "quota exceeded", "overloaded"],
  logging: false,
};
export function loadConfig() { return DEFAULT_CONFIG; }
export function parseModel(model) {
  const slashIndex = model.indexOf("/");
  if (slashIndex === -1) return { providerID: model, modelID: model };
  return { providerID: model.substring(0, slashIndex), modelID: model.substring(slashIndex + 1) };
}
