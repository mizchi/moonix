///|
pub struct NetworkAdapter {
  _unused : Int32
}

///|
pub fn NetworkAdapter::new() -> NetworkAdapter {
  { _unused: 0, }
}

///|
fn deny_network() -> @p3.WasiError {
  @p3.WasiError::FromIpnamelookuperrorcode(
    @p3.IpNameLookupErrorCode::AccessDenied,
  )
}

///|
pub impl @p3.WasiIpNameLookupAdapter for NetworkAdapter with fn resolve_addresses(
  _self,
  _name,
) {
  Err(deny_network())
}
