///|
/// Schema HttpTarget
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct HttpTarget {
  uri : String?
  http_method : String?
  headers : Map[String, String]?
  body : String?
  oauth_token : OAuthToken?
  oidc_token : OidcToken?
}

///|
/// Schema AppEngineHttpTarget
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct AppEngineHttpTarget {
  http_method : String?
  app_engine_routing : AppEngineRouting?
  relative_uri : String?
  headers : Map[String, String]?
  body : String?
}

///|
/// Schema PubsubTarget
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PubsubTarget {
  topic_name : String?
  data : String?
  attributes : Map[String, String]?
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
/// Schema Job
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct Job {
  name : String?
  description : String?
  pubsub_target : PubsubTarget?
  app_engine_http_target : AppEngineHttpTarget?
  http_target : HttpTarget?
  schedule : String?
  time_zone : String?
  user_update_time : String?
  state : String?
  status : Json?
  schedule_time : String?
  last_attempt_time : String?
  retry_config : RetryConfig?
  attempt_deadline : String?
}

///|
/// Schema RetryConfig
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RetryConfig {
  retry_count : Int32?
  max_retry_duration : String?
  min_backoff_duration : String?
  max_backoff_duration : String?
  max_doublings : Int32?
}

///|
/// Schema ListJobsRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListJobsRequest {
  parent : String?
  page_size : Int32?
  page_token : String?
}

///|
/// Schema ListJobsResponse
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ListJobsResponse {
  jobs : Array[Job]?
  next_page_token : String?
}

///|
/// Schema GetJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct GetJobRequest {
  name : String?
}

///|
/// Schema CreateJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct CreateJobRequest {
  parent : String?
  job : Job?
}

///|
/// Schema UpdateJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct UpdateJobRequest {
  job : Job?
  update_mask : String?
}

///|
/// Schema DeleteJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct DeleteJobRequest {
  name : String?
}

///|
/// Schema PauseJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct PauseJobRequest {
  name : String?
}

///|
/// Schema ResumeJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct ResumeJobRequest {
  name : String?
}

///|
/// Schema RunJobRequest
#derive(Eq, Debug, FromJson(rename_fields="camelCase"), ToJson(rename_fields="camelCase"))
pub(all) struct RunJobRequest {
  name : String?
}
