///| API client for logging v2

///| Base URL: https://logging.googleapis.com

///|
pub struct LoggingService {
  base_url : String
  client : @core.GoogleClient
}

///|
pub fn LoggingService::new(
  client : @core.GoogleClient,
  base_url~ : String = "https://logging.googleapis.com",
) -> LoggingService {
  LoggingService::{ base_url, client, }
}

///|
/// CopyLogEntries
pub async fn LoggingService::copy_log_entries(
  self : LoggingService,
  request : CopyLogEntriesRequest,
) -> Json raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + "entries:copy"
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
/// CreateBucket
pub async fn LoggingService::create_bucket(
  self : LoggingService,
  parent : String,
  request : LogBucket,
  bucket_id~ : String? = None,
) -> LogBucket raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match bucket_id {
    Some(v) => qp.push(("bucketId", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "buckets"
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
/// CreateBucketAsync
pub async fn LoggingService::create_bucket_async(
  self : LoggingService,
  parent : String,
  request : LogBucket,
  bucket_id~ : String? = None,
) -> Json raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match bucket_id {
    Some(v) => qp.push(("bucketId", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "buckets:createAsync"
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
/// CreateExclusion
pub async fn LoggingService::create_exclusion(
  self : LoggingService,
  parent : String,
  request : LogExclusion,
) -> LogExclusion raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "exclusions"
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
/// CreateLink
pub async fn LoggingService::create_link(
  self : LoggingService,
  parent : String,
  request : Link,
  link_id~ : String? = None,
) -> Json raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match link_id {
    Some(v) => qp.push(("linkId", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "links"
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
/// CreateLogMetric
pub async fn LoggingService::create_log_metric(
  self : LoggingService,
  parent : String,
  request : LogMetric,
) -> LogMetric raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "metrics"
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
/// CreateSink
pub async fn LoggingService::create_sink(
  self : LoggingService,
  parent : String,
  request : LogSink,
  unique_writer_identity~ : Bool? = None,
) -> LogSink raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match unique_writer_identity {
    Some(v) =>
      qp.push(("uniqueWriterIdentity", if v { "true" } else { "false" }))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "sinks"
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
/// CreateView
pub async fn LoggingService::create_view(
  self : LoggingService,
  parent : String,
  request : LogView,
  view_id~ : String? = None,
) -> LogView raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match view_id {
    Some(v) => qp.push(("viewId", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + parent + "/" + "views"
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
/// DeleteBucket
pub async fn LoggingService::delete_bucket(
  self : LoggingService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// DeleteExclusion
pub async fn LoggingService::delete_exclusion(
  self : LoggingService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// DeleteLink
pub async fn LoggingService::delete_link(
  self : LoggingService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// DeleteLog
pub async fn LoggingService::delete_log(
  self : LoggingService,
  log_name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + log_name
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
/// DeleteLogMetric
pub async fn LoggingService::delete_log_metric(
  self : LoggingService,
  metric_name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + metric_name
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
/// DeleteSink
pub async fn LoggingService::delete_sink(
  self : LoggingService,
  sink_name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + sink_name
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
/// DeleteView
pub async fn LoggingService::delete_view(
  self : LoggingService,
  name : String,
) -> Json raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// GetBucket
pub async fn LoggingService::get_bucket(
  self : LoggingService,
  name : String,
) -> LogBucket raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// GetCmekSettings
pub async fn LoggingService::get_cmek_settings(
  self : LoggingService,
  name : String,
) -> CmekSettings raise @http.HttpError {
  let path = "/" + "v2" + "/" + name + "/" + "cmekSettings"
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
/// GetExclusion
pub async fn LoggingService::get_exclusion(
  self : LoggingService,
  name : String,
) -> LogExclusion raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// GetLink
pub async fn LoggingService::get_link(
  self : LoggingService,
  name : String,
) -> Link raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// GetLogMetric
pub async fn LoggingService::get_log_metric(
  self : LoggingService,
  metric_name : String,
) -> LogMetric raise @http.HttpError {
  let path = "/" + "v2" + "/" + metric_name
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
/// GetSettings
pub async fn LoggingService::get_settings(
  self : LoggingService,
  name : String,
) -> Settings raise @http.HttpError {
  let path = "/" + "v2" + "/" + name + "/" + "settings"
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
/// GetSink
pub async fn LoggingService::get_sink(
  self : LoggingService,
  sink_name : String,
) -> LogSink raise @http.HttpError {
  let path = "/" + "v2" + "/" + sink_name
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
/// GetView
pub async fn LoggingService::get_view(
  self : LoggingService,
  name : String,
) -> LogView raise @http.HttpError {
  let path = "/" + "v2" + "/" + name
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
/// ListBuckets
pub async fn LoggingService::list_buckets(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListBucketsResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + parent + "/" + "buckets"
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
/// ListExclusions
pub async fn LoggingService::list_exclusions(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListExclusionsResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + parent + "/" + "exclusions"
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
/// ListLinks
pub async fn LoggingService::list_links(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListLinksResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + parent + "/" + "links"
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
/// ListLogEntries
pub async fn LoggingService::list_log_entries(
  self : LoggingService,
  request : ListLogEntriesRequest,
) -> ListLogEntriesResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + "entries:list"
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
/// ListLogMetrics
pub async fn LoggingService::list_log_metrics(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListLogMetricsResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + parent + "/" + "metrics"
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
/// ListLogs
pub async fn LoggingService::list_logs(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
  resource_names~ : Array[String]? = None,
) -> ListLogsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match page_size {
    Some(v) => qp.push(("pageSize", v.to_string()))
    None => ()
  }
  match page_token {
    Some(v) => qp.push(("pageToken", url_encode(v)))
    None => ()
  }
  match resource_names {
    Some(vs) =>
      for v in vs {
        qp.push(("resourceNames", url_encode(v)))
      }
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v2" + "/" + parent + "/" + "logs"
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
pub async fn LoggingService::list_monitored_resource_descriptors(
  self : LoggingService,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListMonitoredResourceDescriptorsResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + "monitoredResourceDescriptors"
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
/// ListSinks
pub async fn LoggingService::list_sinks(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListSinksResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + parent + "/" + "sinks"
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
/// ListViews
pub async fn LoggingService::list_views(
  self : LoggingService,
  parent : String,
  page_size~ : Int32? = None,
  page_token~ : String? = None,
) -> ListViewsResponse raise @http.HttpError {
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
  let path = "/" + "v2" + "/" + parent + "/" + "views"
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
/// TailLogEntries
pub async fn LoggingService::tail_log_entries(
  self : LoggingService,
  request : TailLogEntriesRequest,
) -> Array[TailLogEntriesResponse] raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + "entries:tail"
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
  let arr = match json {
    Array(xs) => xs
    _ =>
      raise @http.HttpError::network_message(
        "expected JSON array for server-streaming response",
      )
  }
  let items : Array[TailLogEntriesResponse] = []
  for el in arr {
    let item : TailLogEntriesResponse = @json.from_json(el) catch {
      e => raise @http.HttpError::network_message(e.to_string())
    }
    items.push(item)
  }
  items
}

///|
/// UndeleteBucket
pub async fn LoggingService::undelete_bucket(
  self : LoggingService,
  name : String,
  request : UndeleteBucketRequest,
) -> Json raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name + ":undelete"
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
/// UpdateBucket
pub async fn LoggingService::update_bucket(
  self : LoggingService,
  name : String,
  request : LogBucket,
  update_mask~ : String? = None,
) -> LogBucket raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name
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
/// UpdateBucketAsync
pub async fn LoggingService::update_bucket_async(
  self : LoggingService,
  name : String,
  request : LogBucket,
  update_mask~ : String? = None,
) -> Json raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name + ":updateAsync"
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
/// UpdateCmekSettings
pub async fn LoggingService::update_cmek_settings(
  self : LoggingService,
  name : String,
  request : UpdateCmekSettingsRequest,
  update_mask~ : String? = None,
) -> CmekSettings raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name + "/" + "cmekSettings"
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
/// UpdateExclusion
pub async fn LoggingService::update_exclusion(
  self : LoggingService,
  name : String,
  request : LogExclusion,
  update_mask~ : String? = None,
) -> LogExclusion raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name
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
/// UpdateLogMetric
pub async fn LoggingService::update_log_metric(
  self : LoggingService,
  metric_name : String,
  request : LogMetric,
) -> LogMetric raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + metric_name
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

///|
/// UpdateSettings
pub async fn LoggingService::update_settings(
  self : LoggingService,
  name : String,
  request : Settings,
  update_mask~ : String? = None,
) -> Settings raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name + "/" + "settings"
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
/// UpdateSink
pub async fn LoggingService::update_sink(
  self : LoggingService,
  sink_name : String,
  request : LogSink,
  unique_writer_identity~ : Bool? = None,
  update_mask~ : String? = None,
) -> LogSink raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match unique_writer_identity {
    Some(v) =>
      qp.push(("uniqueWriterIdentity", if v { "true" } else { "false" }))
    None => ()
  }
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + sink_name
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
/// UpdateView
pub async fn LoggingService::update_view(
  self : LoggingService,
  name : String,
  request : LogView,
  update_mask~ : String? = None,
) -> LogView raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match update_mask {
    Some(v) => qp.push(("updateMask", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + name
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
/// WriteLogEntries
pub async fn LoggingService::write_log_entries(
  self : LoggingService,
  request : WriteLogEntriesRequest,
) -> WriteLogEntriesResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v2" + "/" + "entries:write"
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
