///|
fn parse(text : String) -> Json raise @spec.Problem {
  if text.length() > 16777216 {
    raise @spec.Invalid("JSON exceeds 16 Mi UTF-16 units")
  }
  let value = @json.parse(text, reject_duplicate_keys=true) catch {
    _ =>
      raise @spec.Invalid("invalid JSON, duplicate keys or excessive nesting")
  }
  check_depth(value, 16)
  value
}

///|
fn check_depth(value : Json, remaining : Int32) -> Unit raise @spec.Problem {
  match value {
    Array(_) | Object(_) if remaining <= 0 =>
      raise @spec.Invalid("invalid JSON, duplicate keys or excessive nesting")
    Array(children) =>
      for child in children {
        check_depth(child, remaining - 1)
      }
    Object(fields) =>
      for _, child in fields {
        check_depth(child, remaining - 1)
      }
    _ => ()
  }
}

///|
pub fn study_from_json(text : String) -> @spec.Study raise @spec.Problem {
  let value = parse(text)
  let study : @spec.Study = @json.from_json(value) catch {
    _ => raise @spec.Invalid("invalid study fields")
  }
  study.validate()
  study
}

///|
pub fn plan_from_json(text : String) -> @spec.Plan raise @spec.Problem {
  let value = parse(text)
  let plan : @spec.Plan = @json.from_json(value) catch {
    _ => raise @spec.Invalid("invalid plan fields")
  }
  @trails.validate(plan)
  plan
}

///|
pub fn plan_to_json(plan : @spec.Plan) -> String raise @spec.Problem {
  @trails.validate(plan)
  let text = @json.to_json(plan).stringify()
  if text.length() > 16777216 {
    raise @spec.Invalid(
      "serialized plan exceeds text budget; reduce trajectories",
    )
  }
  text
}
