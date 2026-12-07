///| API client for clouderrorreporting v1beta1

///| Base URL: https://clouderrorreporting.googleapis.com

///|
pub struct ClouderrorreportingService {
  base_url : String
  client : @core.GoogleClient
}

///|
pub fn ClouderrorreportingService::new(
  client : @core.GoogleClient,
  base_url~ : String = "https://clouderrorreporting.googleapis.com",
) -> ClouderrorreportingService {
  ClouderrorreportingService::{ base_url, client, }
}

///|
/// DeleteEvents
pub async fn ClouderrorreportingService::delete_events(
  self : ClouderrorreportingService,
  project_name : String,
) -> DeleteEventsResponse raise @http.HttpError {
  let path = "/" + "v1beta1" + "/" + project_name + "/" + "events"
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
/// GetGroup
pub async fn ClouderrorreportingService::get_group(
  self : ClouderrorreportingService,
  group_name : String,
) -> ErrorGroup raise @http.HttpError {
  let path = "/" + "v1beta1" + "/" + group_name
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
/// ListEvents
pub async fn ClouderrorreportingService::list_events(
  self : ClouderrorreportingService,
  project_name : String,
  group_id~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListEventsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match group_id {
    Some(v) => qp.push(("groupId", url_encode(v)))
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
  let path = "/" + "v1beta1" + "/" + project_name + "/" + "events"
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
/// ListGroupStats
pub async fn ClouderrorreportingService::list_group_stats(
  self : ClouderrorreportingService,
  project_name : String,
  alignment~ : String? = None,
  alignment_time~ : String? = None,
  group_id~ : Array[String]? = None,
  order~ : String? = None,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
  timed_count_duration~ : String? = None,
) -> ListGroupStatsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match alignment {
    Some(v) => qp.push(("alignment", url_encode(v)))
    None => ()
  }
  match alignment_time {
    Some(v) => qp.push(("alignmentTime", url_encode(v)))
    None => ()
  }
  match group_id {
    Some(vs) =>
      for v in vs {
        qp.push(("groupId", url_encode(v)))
      }
    None => ()
  }
  match order {
    Some(v) => qp.push(("order", url_encode(v)))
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
  match timed_count_duration {
    Some(v) => qp.push(("timedCountDuration", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v1beta1" + "/" + project_name + "/" + "groupStats"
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
/// ReportErrorEvent
pub async fn ClouderrorreportingService::report_error_event(
  self : ClouderrorreportingService,
  project_name : String,
  request : ReportedErrorEvent,
) -> ReportErrorEventResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1beta1" + "/" + project_name + "/" + "events:report"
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
/// UpdateGroup
pub async fn ClouderrorreportingService::update_group(
  self : ClouderrorreportingService,
  group_name : String,
  request : ErrorGroup,
) -> ErrorGroup raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1beta1" + "/" + group_name
  let url = self.base_url + path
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
