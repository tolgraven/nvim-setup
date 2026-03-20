
local severities = vim.diagnostic.severity

local severity_meta = {
  [severities.ERROR] = { fallback = "E", hl = "DiagnosticSignError" },
  [severities.WARN]  = { fallback = "W", hl = "DiagnosticSignWarn"  },
  [severities.INFO]  = { fallback = "I", hl = "DiagnosticSignInfo"  },
  [severities.HINT]  = { fallback = "H", hl = "DiagnosticSignHint"  },
}

local function get_sign_text(severity)
  local signs = vim.diagnostic.config().signs
  if type(signs) ~= "table" then
    return nil
  end

  -- newer shape:
  -- signs = { text = { [severity] = "…" } }
  if type(signs.text) == "table" then
    return signs.text[severity]
  end

  -- older/sign-define style fallback
  local meta = severity_meta[severity]
  if meta and vim.fn.sign_getdefined(meta.hl)[1] then
    local defined = vim.fn.sign_getdefined(meta.hl)[1]
    if defined and defined.text and defined.text ~= "" then
      return defined.text
    end
  end
end

Diagflow_format = function(diag)
  local meta = severity_meta[diag.severity] or { fallback = "?", hl = "Normal" }
  local sign_text = get_sign_text(diag.severity) or meta.fallback
  local msg = (diag.message or ""):gsub("\r", " "):gsub("\n+", " "):gsub("%s+", " ")
  return string.format("%s %s ·", msg, sign_text)
end

