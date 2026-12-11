local SCORPIO = ScorpioPathfinder
SCORPIO.bundled = {}
function SCORPIO.LoadBundled(text)
  local decoded, err = SCORPIO.DecodeSPF(text)
  if not decoded then SCORPIO.Print("Bundled SPF error: %s", err); return end
  local guides, errors = SCORPIO.Import.Build(decoded)
  if not guides then SCORPIO.Print("Bundled guide error: %s", table.concat(errors or {}, "; ")); return end
  for _, g in ipairs(guides) do SCORPIO.Register(g); SCORPIO.bundled[g.id] = true end
end
