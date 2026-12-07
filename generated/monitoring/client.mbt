///| API client for monitoring v3

///| Base URL: https://monitoring.googleapis.com

///|
pub struct MonitoringService {
  base_url : String
  client : @core.GoogleClient
}

///|
pub fn MonitoringService::new(
  client : @core.GoogleClient,
  base_url~ : String = "https://monitoring.googleapis.com",
) -> MonitoringService {
  MonitoringService::{ base_url, client, }
}

///|
/// CreateAlertPolicy
pub async fn MonitoringService::create_alert_policy(
  self : MonitoringService,
  name : String,
  request : CreateAlertPolicyRequest,
) -> AlertPolicy raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "alertPolicies"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateGroup
pub async fn MonitoringService::create_group(
  self : MonitoringService,
  name : String,
  request : Group,
  validate_only~ : Bool? = None,
) -> Group raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match validate_only {
    Some(v) => qp.push(("validateOnly", if v { "true" } else { "false" }))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "groups"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateMetricDescriptor
pub async fn MonitoringService::create_metric_descriptor(
  self : MonitoringService,
  name : String,
  request : CreateMetricDescriptorRequest,
) -> Json raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "metricDescriptors"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateNotificationChannel
pub async fn MonitoringService::create_notification_channel(
  self : MonitoringService,
  name : String,
  request : CreateNotificationChannelRequest,
) -> NotificationChannel raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "notificationChannels"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateService
pub async fn MonitoringService::create_service(
  self : MonitoringService,
  parent : String,
  request : Service,
  service_id~ : String? = None,
) -> Service raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match service_id {
    Some(v) => qp.push(("serviceId", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + parent + "/" + "services"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateServiceLevelObjective
pub async fn MonitoringService::create_service_level_objective(
  self : MonitoringService,
  parent : String,
  request : CreateServiceLevelObjectiveRequest,
  service_level_objective_id~ : String? = None,
) -> ServiceLevelObjective raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match service_level_objective_id {
    Some(v) => qp.push(("serviceLevelObjectiveId", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + parent + "/" + "serviceLevelObjectives"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateServiceTimeSeries
pub async fn MonitoringService::create_service_time_series(
  self : MonitoringService,
  name : String,
  request : CreateTimeSeriesRequest,
) -> Json raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "timeSeries:createService"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateSnooze
pub async fn MonitoringService::create_snooze(
  self : MonitoringService,
  parent : String,
  request : Snooze,
) -> Snooze raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + parent + "/" + "snoozes"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateTimeSeries
pub async fn MonitoringService::create_time_series(
  self : MonitoringService,
  name : String,
  request : CreateTimeSeriesRequest,
) -> Json raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "timeSeries"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// CreateUptimeCheckConfig
pub async fn MonitoringService::create_uptime_check_config(
  self : MonitoringService,
  parent : String,
  request : CreateUptimeCheckConfigRequest,
) -> UptimeCheckConfig raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + parent + "/" + "uptimeCheckConfigs"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteAlertPolicy
pub async fn MonitoringService::delete_alert_policy(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteGroup
pub async fn MonitoringService::delete_group(
  self : MonitoringService,
  name : String,
  recursive~ : Bool? = None,
) -> Json raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match recursive {
    Some(v) => qp.push(("recursive", if v { "true" } else { "false" }))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteMetricDescriptor
pub async fn MonitoringService::delete_metric_descriptor(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteNotificationChannel
pub async fn MonitoringService::delete_notification_channel(
  self : MonitoringService,
  name : String,
  force~ : Bool? = None,
) -> Json raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match force {
    Some(v) => qp.push(("force", if v { "true" } else { "false" }))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteService
pub async fn MonitoringService::delete_service(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteServiceLevelObjective
pub async fn MonitoringService::delete_service_level_objective(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// DeleteUptimeCheckConfig
pub async fn MonitoringService::delete_uptime_check_config(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::DELETE, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetAlertPolicy
pub async fn MonitoringService::get_alert_policy(
  self : MonitoringService,
  name : String,
) -> AlertPolicy raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetGroup
pub async fn MonitoringService::get_group(
  self : MonitoringService,
  name : String,
) -> Group raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetMetricDescriptor
pub async fn MonitoringService::get_metric_descriptor(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetMonitoredResourceDescriptor
pub async fn MonitoringService::get_monitored_resource_descriptor(
  self : MonitoringService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetNotificationChannel
pub async fn MonitoringService::get_notification_channel(
  self : MonitoringService,
  name : String,
) -> NotificationChannel raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetNotificationChannelDescriptor
pub async fn MonitoringService::get_notification_channel_descriptor(
  self : MonitoringService,
  name : String,
) -> NotificationChannelDescriptor raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetNotificationChannelVerificationCode
pub async fn MonitoringService::get_notification_channel_verification_code(
  self : MonitoringService,
  name : String,
  request : GetNotificationChannelVerificationCodeRequest,
) -> GetNotificationChannelVerificationCodeResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + ":getVerificationCode"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetService
pub async fn MonitoringService::get_service(
  self : MonitoringService,
  name : String,
) -> Service raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetServiceLevelObjective
pub async fn MonitoringService::get_service_level_objective(
  self : MonitoringService,
  name : String,
  view~ : String? = None,
) -> ServiceLevelObjective raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match view {
    Some(v) => qp.push(("view", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetSnooze
pub async fn MonitoringService::get_snooze(
  self : MonitoringService,
  name : String,
) -> Snooze raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// GetUptimeCheckConfig
pub async fn MonitoringService::get_uptime_check_config(
  self : MonitoringService,
  name : String,
) -> UptimeCheckConfig raise @http.HttpError {
  let path = "/" + "v3" + "/" + name
  let url = self.base_url + path
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListAlertPolicies
pub async fn MonitoringService::list_alert_policies(
  self : MonitoringService,
  name : String,
  filter~ : String? = None,
  order_by~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListAlertPoliciesResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match order_by {
    Some(v) => qp.push(("orderBy", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "alertPolicies"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListGroupMembers
pub async fn MonitoringService::list_group_members(
  self : MonitoringService,
  name : String,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListGroupMembersResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "members"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListGroups
pub async fn MonitoringService::list_groups(
  self : MonitoringService,
  name : String,
  ancestors_of_group~ : String? = None,
  children_of_group~ : String? = None,
  descendants_of_group~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListGroupsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match ancestors_of_group {
    Some(v) => qp.push(("ancestorsOfGroup", url_encode(v)))
    None => ()
  }
  match children_of_group {
    Some(v) => qp.push(("childrenOfGroup", url_encode(v)))
    None => ()
  }
  match descendants_of_group {
    Some(v) => qp.push(("descendantsOfGroup", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "groups"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListMetricDescriptors
pub async fn MonitoringService::list_metric_descriptors(
  self : MonitoringService,
  name : String,
  active_only~ : Bool? = None,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListMetricDescriptorsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match active_only {
    Some(v) => qp.push(("activeOnly", if v { "true" } else { "false" }))
    None => ()
  }
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "metricDescriptors"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListMonitoredResourceDescriptors
pub async fn MonitoringService::list_monitored_resource_descriptors(
  self : MonitoringService,
  name : String,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListMonitoredResourceDescriptorsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "monitoredResourceDescriptors"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListNotificationChannelDescriptors
pub async fn MonitoringService::list_notification_channel_descriptors(
  self : MonitoringService,
  name : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListNotificationChannelDescriptorsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "notificationChannelDescriptors"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListNotificationChannels
pub async fn MonitoringService::list_notification_channels(
  self : MonitoringService,
  name : String,
  filter~ : String? = None,
  order_by~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListNotificationChannelsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match order_by {
    Some(v) => qp.push(("orderBy", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "notificationChannels"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListServiceLevelObjectives
pub async fn MonitoringService::list_service_level_objectives(
  self : MonitoringService,
  parent : String,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
  view~ : String? = None,
) -> ListServiceLevelObjectivesResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  match view {
    Some(v) => qp.push(("view", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + parent + "/" + "serviceLevelObjectives"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListServices
pub async fn MonitoringService::list_services(
  self : MonitoringService,
  parent : String,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListServicesResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + parent + "/" + "services"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListSnoozes
pub async fn MonitoringService::list_snoozes(
  self : MonitoringService,
  parent : String,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListSnoozesResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + parent + "/" + "snoozes"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListTimeSeries
pub async fn MonitoringService::list_time_series(
  self : MonitoringService,
  name : String,
  filter~ : String? = None,
  order_by~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
  view~ : String? = None,
) -> ListTimeSeriesResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match order_by {
    Some(v) => qp.push(("orderBy", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  match view {
    Some(v) => qp.push(("view", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + name + "/" + "timeSeries"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListUptimeCheckConfigs
pub async fn MonitoringService::list_uptime_check_configs(
  self : MonitoringService,
  parent : String,
  filter~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListUptimeCheckConfigsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match filter {
    Some(v) => qp.push(("filter", url_encode(v)))
    None => ()
  }
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + parent + "/" + "uptimeCheckConfigs"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// ListUptimeCheckIps
pub async fn MonitoringService::list_uptime_check_ips(
  self : MonitoringService,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListUptimeCheckIpsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v3" + "/" + "uptimeCheckIps"
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(url, @http.HttpMethod::GET, Map([]))
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// QueryTimeSeries
pub async fn MonitoringService::query_time_series(
  self : MonitoringService,
  name : String,
  request : QueryTimeSeriesRequest,
) -> QueryTimeSeriesResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + "/" + "timeSeries:query"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// SendNotificationChannelVerificationCode
pub async fn MonitoringService::send_notification_channel_verification_code(
  self : MonitoringService,
  name : String,
  request : SendNotificationChannelVerificationCodeRequest,
) -> Json raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + ":sendVerificationCode"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateAlertPolicy
pub async fn MonitoringService::update_alert_policy(
  self : MonitoringService,
  alert_policy_name : String,
  request : UpdateAlertPolicyRequest,
  update_mask~ : String? = None,
) -> AlertPolicy raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + alert_policy_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PATCH,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateGroup
pub async fn MonitoringService::update_group(
  self : MonitoringService,
  group_name : String,
  request : Group,
  validate_only~ : Bool? = None,
) -> Group raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match validate_only {
    Some(v) => qp.push(("validateOnly", if v { "true" } else { "false" }))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + group_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PUT,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateNotificationChannel
pub async fn MonitoringService::update_notification_channel(
  self : MonitoringService,
  notification_channel_name : String,
  request : UpdateNotificationChannelRequest,
  update_mask~ : String? = None,
) -> NotificationChannel raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + notification_channel_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PATCH,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateService
pub async fn MonitoringService::update_service(
  self : MonitoringService,
  service_name : String,
  request : Service,
  update_mask~ : String? = None,
) -> Service raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + service_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PATCH,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateServiceLevelObjective
pub async fn MonitoringService::update_service_level_objective(
  self : MonitoringService,
  service_level_objective_name : String,
  request : UpdateServiceLevelObjectiveRequest,
  update_mask~ : String? = None,
) -> ServiceLevelObjective raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + service_level_objective_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PATCH,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateSnooze
pub async fn MonitoringService::update_snooze(
  self : MonitoringService,
  snooze_name : String,
  request : Snooze,
  update_mask~ : String? = None,
) -> Snooze raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + snooze_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PATCH,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// UpdateUptimeCheckConfig
pub async fn MonitoringService::update_uptime_check_config(
  self : MonitoringService,
  uptime_check_config_name : String,
  request : UpdateUptimeCheckConfigRequest,
  update_mask~ : String? = None,
) -> UptimeCheckConfig raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + uptime_check_config_name
  let url = if qs.is_empty() {
    self.base_url + path
  } else {
    self.base_url + path + "?" + qs
  }
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::PATCH,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}

///|
/// VerifyNotificationChannel
pub async fn MonitoringService::verify_notification_channel(
  self : MonitoringService,
  name : String,
  request : VerifyNotificationChannelRequest,
) -> NotificationChannel raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v3" + "/" + name + ":verify"
  let url = self.base_url + path
  let req = @http.HttpRequest::new(
    url,
    @http.HttpMethod::POST,
    h,
    body=Some(body),
  )
  let resp = self.client.request(req)
  if resp.status_code >= 400 {
    raise @http.HttpError::network_message(
      "HTTP " + resp.status_code.to_string() + ": " + resp.body,
    )
  }
  let json = @json.parse(resp.body) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
  @json.from_json(json) catch {
    e => raise @http.HttpError::network_message(e.to_string())
  }
}
