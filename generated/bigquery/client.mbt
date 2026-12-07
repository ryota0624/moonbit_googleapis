///| API client for bigquery_storage v1

///| Base URL: https://bigquerystorage.googleapis.com

///|
pub struct Bigquery_storageService {
  base_url : String
  client : @core.GoogleClient
}

///|
pub fn Bigquery_storageService::new(
  client : @core.GoogleClient,
  base_url~ : String = "https://bigquerystorage.googleapis.com",
) -> Bigquery_storageService {
  Bigquery_storageService::{ base_url, client, }
}

///|
/// AppendRows
pub async fn Bigquery_storageService::append_rows(
  self : Bigquery_storageService,
  write_stream : String,
  request : AppendRowsRequest,
) -> Array[AppendRowsResponse] raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1" + "/" + write_stream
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
  let items : Array[AppendRowsResponse] = []
  for el in arr {
    let item : AppendRowsResponse = @json.from_json(el) catch {
      e => raise @http.HttpError::network_message(e.to_string())
    }
    items.push(item)
  }
  items
}

///|
/// BatchCommitWriteStreams
pub async fn Bigquery_storageService::batch_commit_write_streams(
  self : Bigquery_storageService,
  parent : String,
  write_streams~ : Array[String]? = None,
) -> BatchCommitWriteStreamsResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match write_streams {
    Some(vs) =>
      for v in vs {
        qp.push(("writeStreams", url_encode(v)))
      }
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v1" + "/" + parent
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
/// CreateReadSession
pub async fn Bigquery_storageService::create_read_session(
  self : Bigquery_storageService,
  read_session_table : String,
  request : CreateReadSessionRequest,
) -> ReadSession raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1" + "/" + read_session_table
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
/// CreateWriteStream
pub async fn Bigquery_storageService::create_write_stream(
  self : Bigquery_storageService,
  parent : String,
  request : CreateWriteStreamRequest,
) -> WriteStream raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1" + "/" + parent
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
/// FinalizeWriteStream
pub async fn Bigquery_storageService::finalize_write_stream(
  self : Bigquery_storageService,
  name : String,
  request : FinalizeWriteStreamRequest,
) -> FinalizeWriteStreamResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1" + "/" + name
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
/// FlushRows
pub async fn Bigquery_storageService::flush_rows(
  self : Bigquery_storageService,
  write_stream : String,
  request : FlushRowsRequest,
) -> FlushRowsResponse raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1" + "/" + write_stream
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
/// GetWriteStream
pub async fn Bigquery_storageService::get_write_stream(
  self : Bigquery_storageService,
  name : String,
  request : GetWriteStreamRequest,
) -> WriteStream raise @http.HttpError {
  let body = @json.ToJson::to_json(request).stringify()
  let h : Map[String, String] = Map([])
  h.set("Content-Type", "application/json")
  let path = "/" + "v1" + "/" + name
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
/// ReadRows
pub async fn Bigquery_storageService::read_rows(
  self : Bigquery_storageService,
  read_stream : String,
  offset~ : String? = None,
) -> Array[ReadRowsResponse] raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match offset {
    Some(v) => qp.push(("offset", url_encode(v)))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v1" + "/" + read_stream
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
  let arr = match json {
    Array(xs) => xs
    _ =>
      raise @http.HttpError::network_message(
        "expected JSON array for server-streaming response",
      )
  }
  let items : Array[ReadRowsResponse] = []
  for el in arr {
    let item : ReadRowsResponse = @json.from_json(el) catch {
      e => raise @http.HttpError::network_message(e.to_string())
    }
    items.push(item)
  }
  items
}

///|
/// SplitReadStream
pub async fn Bigquery_storageService::split_read_stream(
  self : Bigquery_storageService,
  name : String,
  fraction~ : Double? = None,
) -> SplitReadStreamResponse raise @http.HttpError {
  let qp : Array[(String, String)] = []
  match fraction {
    Some(v) => qp.push(("fraction", v.to_string()))
    None => ()
  }
  let qs = build_query_string(qp)
  let path = "/" + "v1" + "/" + name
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
