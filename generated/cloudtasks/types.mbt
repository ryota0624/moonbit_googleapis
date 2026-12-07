///|
/// Schema HttpRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct HttpRequest {
  url : String?
  http_method : String?
  headers : Map[String, String]?
  body : String?
  oauth_token : OAuthToken?
  oidc_token : OidcToken?
}

///|
/// Schema AppEngineHttpRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppEngineHttpRequest {
  http_method : String?
  app_engine_routing : AppEngineRouting?
  relative_uri : String?
  headers : Map[String, String]?
  body : String?
}

///|
/// Schema AppEngineRouting
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppEngineRouting {
  service : String?
  version : String?
  instance : String?
  host : String?
}

///|
/// Schema OAuthToken
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct OAuthToken {
  service_account_email : String?
  scope : String?
}

///|
/// Schema OidcToken
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct OidcToken {
  service_account_email : String?
  audience : String?
}

///|
/// Schema Queue
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Queue {
  name : String?
  app_engine_routing_override : AppEngineRouting?
  rate_limits : RateLimits?
  retry_config : RetryConfig?
  state : String?
  purge_time : String?
  stackdriver_logging_config : StackdriverLoggingConfig?
}

///|
/// Schema RateLimits
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RateLimits {
  max_dispatches_per_second : Double?
  max_burst_size : Int32?
  max_concurrent_dispatches : Int32?
}

///|
/// Schema RetryConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RetryConfig {
  max_attempts : Int32?
  max_retry_duration : String?
  min_backoff : String?
  max_backoff : String?
  max_doublings : Int32?
}

///|
/// Schema StackdriverLoggingConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct StackdriverLoggingConfig {
  sampling_ratio : Double?
}

///|
/// Schema Task
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Task {
  name : String?
  app_engine_http_request : AppEngineHttpRequest?
  http_request : HttpRequest?
  schedule_time : String?
  create_time : String?
  dispatch_deadline : String?
  dispatch_count : Int32?
  response_count : Int32?
  first_attempt : Attempt?
  last_attempt : Attempt?
  view : String?
}

///|
/// Schema Attempt
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Attempt {
  schedule_time : String?
  dispatch_time : String?
  response_time : String?
  response_status : Json?
}

///|
/// Schema ListQueuesRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListQueuesRequest {
  parent : String?
  filter : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListQueuesResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListQueuesResponse {
  queues : Array[Queue]?
  next_page_token : String?
}

///|
/// Schema GetQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetQueueRequest {
  name : String?
}

///|
/// Schema CreateQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateQueueRequest {
  parent : String?
  queue : Queue?
}

///|
/// Schema UpdateQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateQueueRequest {
  queue : Queue?
  update_mask : String?
}

///|
/// Schema DeleteQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteQueueRequest {
  name : String?
}

///|
/// Schema PurgeQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PurgeQueueRequest {
  name : String?
}

///|
/// Schema PauseQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PauseQueueRequest {
  name : String?
}

///|
/// Schema ResumeQueueRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ResumeQueueRequest {
  name : String?
}

///|
/// Schema ListTasksRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTasksRequest {
  parent : String?
  response_view : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListTasksResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListTasksResponse {
  tasks : Array[Task]?
  next_page_token : String?
}

///|
/// Schema GetTaskRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetTaskRequest {
  name : String?
  response_view : String?
}

///|
/// Schema CreateTaskRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateTaskRequest {
  parent : String?
  task : Task?
  response_view : String?
}

///|
/// Schema DeleteTaskRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteTaskRequest {
  name : String?
}

///|
/// Schema RunTaskRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RunTaskRequest {
  name : String?
  response_view : String?
}
