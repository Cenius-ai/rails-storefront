# Secret key base for verifying signed cookies and encrypted data.
# In development, a hardcoded fallback is used so the app boots with zero configuration.
# In production, set SECRET_KEY_BASE via environment variable.
Rails.application.config.secret_key_base = ENV.fetch("SECRET_KEY_BASE") {
  if Rails.env.production?
    raise "SECRET_KEY_BASE must be set in production"
  else
    "cenius-dev-a3f7b2c1d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2e3f4a5b6c7d8e9f0"
  end
}
